this.perk_ssu_dryad_summon_snake <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuDryadSummonSnake);
	}

	function onAdded()
	{
		if (!::Legends.Actives.has(this, ::Legends.Active.SsuDryadSummonSnake))
		{
			::Legends.Actives.grant(this, ::Legends.Active.SsuDryadSummonSnake);
		}
	}

	function onRemoved()
	{
		::Legends.Actives.remove(this, ::Legends.Active.SsuDryadSummonSnake);
	}

});

