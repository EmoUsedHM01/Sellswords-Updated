this.perk_ssu_special_initiative <- this.inherit("scripts/skills/skill", {
	m = {
		DamageMult = 1.25,
		FirstRound = -1
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuSpecialInitiative);
		this.m.Type = this.Const.SkillType.Perk | this.Const.SkillType.StatusEffect;
	}

	function isFirst()
	{
		return this.m.FirstRound != -1 && this.m.FirstRound == ::Tactical.TurnSequenceBar.getCurrentRound();
	}

	function isHidden()
	{
		return !this.isFirst();
	}

	function getTooltip()
	{
		local tooltip = this.skill.getTooltip();

		tooltip.push({
			id = 6,
			type = "text",
			icon = "ui/icons/damage_dealt.png",
			text = ::SSU.text(::SSU.Strings.perk_ssu_special_initiative.Tooltip, ::Math.round((this.m.DamageMult - 1.0) * 100))
		});

		return tooltip;
	}

	function onUpdate( _properties )
	{
		if (this.isFirst())
			_properties.DamageTotalMult *= this.m.DamageMult;
	}

	function onTurnStart()
	{
		local actor = this.getContainer().getActor();
		this.m.FirstRound = -1;

		// first means nobody else has acted or waited yet this round
		foreach (entity in ::Tactical.TurnSequenceBar.getAllEntities())
		{
			if (entity.getID() != actor.getID() && (entity.m.IsTurnDone || entity.m.IsWaitActionSpent))
				return;
		}

		this.m.FirstRound = ::Tactical.TurnSequenceBar.getCurrentRound();
	}

	function onCombatFinished()
	{
		this.m.FirstRound = -1;
	}

});