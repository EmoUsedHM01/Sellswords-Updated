this.perk_ssu_dryad_natural_regrowth <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuDryadNaturalRegrowth);
	}

	function onAdded()
	{
		if (!::Legends.Actives.has(this, ::Legends.Active.SsuDryadNaturalRegrowth))
		{
			::Legends.Actives.grant(this, ::Legends.Active.SsuDryadNaturalRegrowth);
		}
	}

	function onRemoved()
	{
		::Legends.Actives.remove(this, ::Legends.Active.SsuDryadNaturalRegrowth);
	}

});
