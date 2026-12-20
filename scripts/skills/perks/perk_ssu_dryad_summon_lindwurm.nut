this.perk_ssu_dryad_summon_lindwurm <- this.inherit("scripts/skills/skill", {
	m = {
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuDryadSummonLindwurm);
	}
	
	function onAdded()
	{
		if (!this.m.Container.hasSkill("actives.ssu_dryad_summon_lindy"))
		{
			this.m.Container.add(this.new("scripts/skills/actives/ssu_dryad_summon_lindy"));
		}
	}

	function onRemoved()
	{
		this.m.Container.removeByID("actives.ssu_dryad_summon_lindy");
	}

});