this.perk_ssu_special_fatigue <- this.inherit("scripts/skills/skill", {
	m = {
		FatPerAP = 0.08,
		HasRecovered = false
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuSpecialFatigue);
	}

	function onUpdate( _properties )
	{
		_properties.AggroMult *= 1.2;
	}

	function onTurnStart()
	{
		this.m.HasRecovered = false;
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

});
