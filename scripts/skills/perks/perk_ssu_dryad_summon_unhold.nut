this.perk_ssu_dryad_summon_unhold <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuDryadSummonUnhold);
	}

	function onAdded()
	{
		if (!this.m.Container.hasSkill("actives.ssu_dryad_summon_unhold"))
		{
			this.m.Container.add(this.new("scripts/skills/actives/ssu_dryad_summon_unhold"));
		}
	}

	function onRemoved()
	{
		this.m.Container.removeByID("actives.ssu_dryad_summon_unhold");
	}

});
