this.perk_ssu_boxstep <- this.inherit("scripts/skills/skill", {
	m = {
		HasMoved = true
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuBoxstep);
		this.m.Type = ::Const.SkillType.Perk | ::Const.SkillType.StatusEffect;
	}

	function isFreeMoveReady()
	{
		local actor = this.getContainer().getActor();
		return !this.m.HasMoved && actor.isPlacedOnMap() && ::SSU.Blade.isHoldingBlade(actor) && ::Tactical.TurnSequenceBar.isActiveEntity(actor);
	}

	function isHidden()
	{
		return !this.isFreeMoveReady();
	}

	function getTooltip()
	{
		local tooltip = this.skill.getTooltip();

		tooltip.push({
			id = 10,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.perk_ssu_boxstep.Tooltip
		});

		return tooltip;
	}

	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		local actor = this.getContainer().getActor();

		if (_skill == null || !_skill.isAttack() || _skill.isRanged())
			return;

		if (actor.isPlacedOnMap() && ::SSU.Blade.isHoldingBlade(actor) && ::Tactical.TurnSequenceBar.isActiveEntity(actor))
			this.m.HasMoved = false;
	}

	function onUpdate( _properties )
	{
		if (this.isFreeMoveReady())
			_properties.IsImmuneToZoneOfControl = true;
	}

	function onTurnStart()
	{
		this.m.HasMoved = true;
	}

	function onTurnEnd()
	{
		this.m.HasMoved = true;
	}

	function onCombatStarted()
	{
		this.m.HasMoved = true;
	}

	function onCombatFinished()
	{
		this.m.HasMoved = true;
	}

});
