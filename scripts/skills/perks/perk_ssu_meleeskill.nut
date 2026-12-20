this.perk_ssu_meleeskill <- this.inherit("scripts/skills/skill", {
	m = {
		IsFollowingUp = false
	},
	function create()
	{
		this.m.ID = "perk.ssu_meleeskill";
		this.m.Name = this.Const.Strings.PerkName.SsuMeleeskill;
		this.m.Description = this.Const.Strings.PerkDescription.SsuMeleeskill;
		this.m.Icon = "ui/perks/ssu_special_meleeskill.png";
		this.m.Type = this.Const.SkillType.Perk;
		this.m.Order = this.Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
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

		_tag.Properties.DamageTotalMult *= 0.2;
		local chance_to_hit = _tag.Skill.getHitchance(target);
		local rolled = ::Math.rand(1, 100);
		local log = rolled <= chance_to_hit ? ::Mod_Sellswords.Strings.perk_ssu_meleeskill.Log1 : ::Mod_Sellswords.Strings.perk_ssu_meleeskill.Log2;
		::Tactical.EventLog.logEx(::Mod_Sellswords.text(log, ::Const.UI.getColorizedEntityName(actor), _tag.Skill.getName(), ::Const.UI.getColorizedEntityName(target), ::Math.min(95, ::Math.max(5, chance_to_hit)), rolled));

		if (rolled > chance_to_hit)
			return;

		this.m.IsFollowingUp = true;
		this.onScheduledTargetHit({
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
