this.perk_ssu_dryad_natural_regrowth <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuDryadNaturalRegrowth);
	}

	function onAdded()
	{
		if (!this.m.Container.hasSkill("actives.ssu_dryad_natural_regrowth"))
		{
			this.m.Container.add(this.new("scripts/skills/actives/ssu_dryad_natural_regrowth"));
		}
	}

	function onRemoved()
	{
		this.m.Container.removeByID("actives.ssu_dryad_natural_regrowth");
	}

});
