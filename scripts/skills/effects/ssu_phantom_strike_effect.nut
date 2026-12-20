this.ssu_phantom_strike_effect <- this.inherit("scripts/skills/skill", {
	m = {
		Stacks = 0,
		MaxStacks = 8,
		BaseDamage = 0.2,
		DamagePerStack = 0.1,
		IsFollowingUp = false
	},
	function create()
	{
		this.m.ID = "effects.ssu_phantom_strike";
		this.m.Name = ::SSU.Strings.ssu_phantom_strike_effect.Name;
		this.m.Description = ::SSU.Strings.ssu_phantom_strike_effect.Description;
		this.m.Icon = "skills/ssu_effect_phantom_strike.png";
		this.m.Type = this.Const.SkillType.Special | this.Const.SkillType.StatusEffect;
		this.m.Order = this.Const.SkillOrder.VeryLast;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	function getName()
	{
		return this.m.Stacks > 0 ? this.m.Name + " (x" + this.m.Stacks + ")" : this.m.Name;
	}

	function getDamageMult()
	{
		return ::Math.minf(1.0, this.m.BaseDamage + this.m.DamagePerStack * this.m.Stacks);
	}

	function getTooltip()
	{
		local ret = this.skill.getTooltip();
		ret.extend([
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::SSU.text(::SSU.Strings.ssu_phantom_strike_effect.Tooltip1, this.m.Stacks, this.m.MaxStacks)
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/damage_dealt.png",
				text = ::SSU.text(::SSU.Strings.ssu_phantom_strike_effect.Tooltip2, ::Math.round(this.getDamageMult() * 100))
			}
		]);
		return ret;
	}

	function isPhantomAttack( _skill )
	{
		local actor = this.getContainer().getActor();
		local weapon = actor.getMainhandItem();

		if (this.m.IsFollowingUp || this.isGarbage() || _skill == null || !_skill.isAttack() || !_skill.isRanged() || weapon == null)
			return false;

		return weapon.isWeaponType(::Const.Items.WeaponType.Bow) || weapon.isWeaponType(::Const.Items.WeaponType.Crossbow);
	}

	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		if (!this.isPhantomAttack(_skill))
			return;

		local actor = this.getContainer().getActor();

		if (!::Legends.S.isEntityNullOrDead(actor, _targetEntity))
		{
			::Legends.S.delayEvaluationForFollowUp(actor, _skill);

			::Time.scheduleEvent(::TimeUnit.Virtual, ::Const.Combat.RiposteDelay, this.executePhantomStrike.bindenv(this), {
				Skill = _skill,
				Target = _targetEntity,
				DamageMult = this.getDamageMult(),
				Properties = this.getContainer().buildPropertiesForUse(_skill, _targetEntity)
			});
		}

		this.m.Stacks = ::Math.min(this.m.MaxStacks, this.m.Stacks + 1);
	}

	function onTargetMissed( _skill, _targetEntity )
	{
		if (this.isPhantomAttack(_skill))
			this.m.Stacks = 0;
	}

	function executePhantomStrike( _tag )
	{
		if (this.getContainer() == null || ::MSU.isNull(_tag.Skill) || _tag.Skill.getContainer() == null)
			return;

		local actor = this.getContainer().getActor();
		local target = _tag.Target;

		if (::Legends.S.isEntityNullOrDead(actor, target) || !actor.isPlacedOnMap() || !target.isPlacedOnMap())
			return;

		_tag.Properties.DamageTotalMult *= _tag.DamageMult;

		if (!actor.isHiddenToPlayer() && target.getTile().IsVisibleForPlayer)
			::Tactical.EventLog.log(::SSU.text(::SSU.Strings.ssu_phantom_strike_effect.Log, ::Const.UI.getColorizedEntityName(actor), ::Const.UI.getColorizedEntityName(target), ::Math.round(_tag.DamageMult * 100)));

		this.m.IsFollowingUp = true;
		this.getContainer().setBusy(true);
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

	function onCombatStarted()
	{
		this.m.Stacks = 0;
	}

	function onCombatFinished()
	{
		this.m.Stacks = 0;
		this.m.IsFollowingUp = false;
	}

});
