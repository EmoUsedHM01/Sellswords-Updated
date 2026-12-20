this.perk_ssu_assistance <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuAssistance);
	}

	function onAdded()
	{
		if (!this.m.Container.hasSkill("actives.ssu_assistance"))
		{
			this.m.Container.add(this.new("scripts/skills/actives/ssu_assistance_skill"));
		}
	}

	function onRemoved()
	{
		this.m.Container.removeByID("actives.ssu_assistance");
		this.m.Container.removeByID("effects.ssu_assistance");
	}

});
