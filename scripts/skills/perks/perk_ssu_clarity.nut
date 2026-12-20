this.perk_ssu_clarity <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuClarity);
	}

	function onAdded()
	{
		if (!this.m.Container.hasSkill("actives.ssu_clarity"))
		{
			this.m.Container.add(this.new("scripts/skills/actives/ssu_clarity_skill"));
		}		
	}

	function onRemoved()
	{
		this.m.Container.removeByID("actives.ssu_clarity");	
	}

});

