this.ssu_barbarian_madman_frozen <- this.inherit("scripts/entity/tactical/humans/barbarian_madman", {
	m = {},
	function create()
	{
		this.barbarian_madman.create();
		this.m.Name = ::SSU.Strings.Entity.SsuFrozenMadman;
		this.m.XP = this.m.XP * 2;
	}

	function onInit()
	{
		this.barbarian_madman.onInit();
		local b = this.m.BaseProperties;
		b.ActionPoints += 3;
		b.Hitpoints += 250;
		b.MeleeSkill += 20;
		b.MeleeDefense += 10;
		b.RangedDefense += 30;
		b.Initiative += 45;
		b.IsImmuneToDisarm = true;
		b.IsImmuneToRoot = true;
		b.IsAffectedByInjuries = true;
		this.m.Hitpoints = b.Hitpoints;
		::Legends.Perks.grant(this, ::Legends.Perk.Berserk);
		::Legends.Perks.grant(this, ::Legends.Perk.Duelist);
		::Legends.Perks.grant(this, ::Legends.Perk.Colossus);
		::Legends.Perks.grant(this, ::Legends.Perk.LegendMuscularity);
		this.m.Skills.update();
	}

	function assignRandomEquipment()
	{
		this.m.Items.equip(this.new("scripts/items/weapons/legendary/ssu_legendary_axe"));
		this.barbarian_madman.assignRandomEquipment();
	}

});
