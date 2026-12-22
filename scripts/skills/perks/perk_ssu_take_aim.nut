this.perk_ssu_take_aim <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuTakeAim);
	}

	function onAdded()
	{
		if (!::Legends.Actives.has(this, ::Legends.Active.SsuTakeAim))
			::Legends.Actives.grant(this, ::Legends.Active.SsuTakeAim);
	}

	function onRemoved()
	{
		::Legends.Actives.remove(this, ::Legends.Active.SsuTakeAim);
	}

});
