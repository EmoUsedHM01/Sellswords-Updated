this.ssu_nomad_blessed <- this.inherit("scripts/entity/tactical/humans/desert_devil", {
	m = {},
	function create()
	{
		this.desert_devil.create();
		this.m.Type = this.Const.EntityType.SsuNomadBlessed;
		this.m.Name = this.Const.Strings.EntityName[this.m.Type];
	}

	function onInit()
	{
		this.desert_devil.onInit();
		this.addSprite("ssu_holy_eyes").setBrush("ssu_nomad_holy_eyes");
		this.m.Skills.add(this.new("scripts/skills/perks/perk_legend_tumble"));
	}

	function onFactionChanged()
	{
		this.desert_devil.onFactionChanged();

		if (this.hasSprite("ssu_holy_eyes"))
			this.getSprite("ssu_holy_eyes").setHorizontalFlipping(!this.isAlliedWithPlayer());
	}

	function assignRandomEquipment()
	{
		if (!this.m.IsMiniboss)
			this.makeMiniboss();

		this.desert_devil.assignRandomEquipment();
	}

});
