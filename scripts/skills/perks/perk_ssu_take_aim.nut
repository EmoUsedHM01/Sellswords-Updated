this.perk_ssu_take_aim <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuTakeAim);
	}

	function onAdded()
	{
		if (!this.getContainer().hasSkill("actives.ssu_take_aim"))
			this.getContainer().add(this.new("scripts/skills/actives/ssu_take_aim"));
	}

	function onRemoved()
	{
		this.getContainer().removeByID("actives.ssu_take_aim");
	}

});
