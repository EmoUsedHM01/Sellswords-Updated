this.perk_ssu_assistance <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuAssistance);
	}

	function onAdded()
	{
		if (!::Legends.Actives.has(this, ::Legends.Active.SsuAssistance))
		{
			::Legends.Actives.grant(this, ::Legends.Active.SsuAssistance);
		}
	}

	function onRemoved()
	{
		::Legends.Actives.remove(this, ::Legends.Active.SsuAssistance);
		::Legends.Effects.remove(this, ::Legends.Effect.SsuAssistance);
	}

});
