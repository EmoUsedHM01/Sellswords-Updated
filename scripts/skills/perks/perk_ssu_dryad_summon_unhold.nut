this.perk_ssu_dryad_summon_unhold <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuDryadSummonUnhold);
	}

	function onAdded()
	{
		if (!::Legends.Actives.has(this, ::Legends.Active.SsuDryadSummonUnhold))
		{
			::Legends.Actives.grant(this, ::Legends.Active.SsuDryadSummonUnhold);
		}
	}

	function onRemoved()
	{
		::Legends.Actives.remove(this, ::Legends.Active.SsuDryadSummonUnhold);
	}

});
