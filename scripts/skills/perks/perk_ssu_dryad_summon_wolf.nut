this.perk_ssu_dryad_summon_wolf <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuDryadSummonWolf);
	}

	function onAdded()
	{
		if (!::Legends.Actives.has(this, ::Legends.Active.SsuDryadSummonWolf))
		{
			::Legends.Actives.grant(this, ::Legends.Active.SsuDryadSummonWolf);
		}
	}

	function onRemoved()
	{
		::Legends.Actives.remove(this, ::Legends.Active.SsuDryadSummonWolf);
	}

});

