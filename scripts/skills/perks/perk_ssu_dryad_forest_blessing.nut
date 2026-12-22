this.perk_ssu_dryad_forest_blessing <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuDryadForestBlessing);
	}

	function onAdded()
	{
		if (!::Legends.Actives.has(this, ::Legends.Active.SsuDryadForestBlessing))
		{
			::Legends.Actives.grant(this, ::Legends.Active.SsuDryadForestBlessing);
		}
	}

	function onRemoved()
	{
		::Legends.Actives.remove(this, ::Legends.Active.SsuDryadForestBlessing);
	}

});
