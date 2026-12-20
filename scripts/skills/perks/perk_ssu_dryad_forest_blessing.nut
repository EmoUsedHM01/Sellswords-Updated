this.perk_ssu_dryad_forest_blessing <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuDryadForestBlessing);
	}

	function onAdded()
	{
		if (!this.m.Container.hasSkill("actives.ssu_dryad_forest_blessing"))
		{
			this.m.Container.add(this.new("scripts/skills/actives/ssu_dryad_forest_blessing"));
		}
	}

	function onRemoved()
	{
		this.m.Container.removeByID("actives.ssu_dryad_forest_blessing");
	}

});
