this.perk_ssu_dryad_summon_lindwurm <- this.inherit("scripts/skills/skill", {
	m = {
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuDryadSummonLindwurm);
	}
	
	function onAdded()
	{
		if (!::Legends.Actives.has(this, ::Legends.Active.SsuDryadSummonLindy))
		{
			::Legends.Actives.grant(this, ::Legends.Active.SsuDryadSummonLindy);
		}
	}

	function onRemoved()
	{
		::Legends.Actives.remove(this, ::Legends.Active.SsuDryadSummonLindy);
	}

});