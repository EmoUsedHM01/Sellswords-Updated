this.perk_ssu_special_fatigue <- this.inherit("scripts/skills/skill", {
	m = {
		FatPerAP = 0.08,
		HasRecovered = false,
		FatigueLimit = 0.25,
		IsInEffect = false
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuSpecialFatigue);
		this.m.Type = ::Const.SkillType.Perk | ::Const.SkillType.StatusEffect;
	}

	function isHidden()
	{
		return !this.m.IsInEffect;
	}

	function getTooltip()
	{
		local tooltip = this.skill.getTooltip();

		tooltip.push({
			id = 10,
			type = "text",
			icon = "ui/icons/action_points.png",
			text = ::SSU.text(::SSU.Strings.perk_ssu_special_fatigue.Tooltip, 1)
		});

		return tooltip;
	}

	function onUpdate( _properties )
	{
		_properties.AggroMult *= 1.2;

		if (this.m.IsInEffect)
			_properties.ActionPoints += 1;
	}

	function onTurnStart()
	{
		local actor = this.getContainer().getActor();
		this.m.HasRecovered = false;
		this.m.IsInEffect = actor.getFatigue() <= actor.getFatigueMax() * this.m.FatigueLimit;

		if (this.m.IsInEffect)
			actor.setActionPoints(actor.getActionPoints() + 1);
	}

	function onAnySkillExecuted( _skill, _targetTile, _targetEntity, _forFree )
	{
		if (_skill.getID() == "actives.recover")
			this.m.HasRecovered = true;
	}

	function onTurnEnd()
	{
		local actor = this.getContainer().getActor();
		local ap = actor.getActionPoints();
		this.m.IsInEffect = false;

		if (this.m.HasRecovered || ap <= 0 || actor.getFatigue() <= 0)
			return;

		local fatigue = ::Math.min(actor.getFatigue(), ::Math.floor(ap * this.m.FatPerAP * actor.getFatigueMax()));

		if (fatigue <= 0)
			return;

		actor.setFatigue(actor.getFatigue() - fatigue);
		actor.setActionPoints(0);

		if (!actor.isHiddenToPlayer())
		{
			actor.playSound(::Const.Sound.ActorEvent.Fatigue, ::Const.Sound.Volume.Actor * actor.getSoundVolume(::Const.Sound.ActorEvent.Fatigue));
			::Tactical.EventLog.log(::SSU.text(::SSU.Strings.perk_ssu_special_fatigue.Log, ::Const.UI.getColorizedEntityName(actor), fatigue));
		}
	}

	function onCombatFinished()
	{
		this.m.IsInEffect = false;
	}

});
