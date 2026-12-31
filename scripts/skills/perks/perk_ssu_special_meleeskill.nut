this.perk_ssu_special_meleeskill <- this.inherit("scripts/skills/skill", {
	m = {
		IsFollowingUp = false
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuSpecialMeleeskill);
	}
	
	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		this.scheduleFollowUp(_skill, _targetEntity);
	}

	function onTargetMissed( _skill, _targetEntity )
	{
		if (_targetEntity == null || !_targetEntity.isAttackable())
			return;

		this.scheduleFollowUp(_skill, _targetEntity);
	}

	// the follow-up is scheduled like the Legends follow-up attacks rather than the effect shit I had going on before (why did I do that?)
	function scheduleFollowUp( _skill, _targetEntity )
	{
		if (this.m.IsFollowingUp || _skill == null || _skill == this)
			return;

		local actor = this.getContainer().getActor();

		if (::Legends.S.isEntityNullOrDead(actor, _targetEntity))
			return;

		::Legends.S.delayEvaluationForFollowUp(actor, _skill);

		::Time.scheduleEvent(::TimeUnit.Virtual, ::Const.Combat.RiposteDelay, this.executeFollowUp.bindenv(this), {
			Skill = _skill,
			Target = _targetEntity,
			Properties = this.getContainer().buildPropertiesForUse(_skill, _targetEntity)
		});
	}

	function executeFollowUp( _tag )
	{
		if (this.getContainer() == null || ::MSU.isNull(_tag.Skill) || _tag.Skill.getContainer() == null)
			return;

		local actor = this.getContainer().getActor();
		local target = _tag.Target;

		if (::Legends.S.isEntityNullOrDead(actor, target) || !actor.isPlacedOnMap() || !target.isPlacedOnMap())
			return;

		// the follow-up deals half of the current Melee Skill as a percentage of the damage
		_tag.Properties.DamageTotalMult *= ::Math.max(0, actor.getCurrentProperties().getMeleeSkill()) * 0.005;
		local chance_to_hit = _tag.Skill.getHitchance(target);
		local rolled = ::Math.rand(1, 100);
		local log = rolled <= chance_to_hit ? ::SSU.Strings.perk_ssu_special_meleeskill.Log1 : ::SSU.Strings.perk_ssu_special_meleeskill.Log2;
		::Tactical.EventLog.logEx(::SSU.text(log, ::Const.UI.getColorizedEntityName(actor), _tag.Skill.getName(), ::Const.UI.getColorizedEntityName(target), ::Math.min(95, ::Math.max(5, chance_to_hit)), rolled));

		if (rolled > chance_to_hit)
			return;

		this.m.IsFollowingUp = true;
		_tag.Skill.onScheduledTargetHit({
			Skill = _tag.Skill,
			Container = this.getContainer(),
			User = actor,
			TargetEntity = target,
			Properties = _tag.Properties,
			DistanceToTarget = actor.getTile().getDistanceTo(target.getTile())
		});
		this.m.IsFollowingUp = false;
	}

});
