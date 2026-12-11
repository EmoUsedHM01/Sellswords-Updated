this.ssu_barbarian_madman_frozen <- this.inherit("scripts/entity/tactical/humans/barbarian_madman", {
	m = {},
	function create()
	{
		this.barbarian_madman.create();
		this.m.Name = ::Mod_Sellswords.Strings.Entity.SsuFrozenMadman;
		this.m.XP = this.m.XP * 2;
	}

	function onInit()
	{
		this.barbarian_madman.onInit();
		local b = this.m.BaseProperties;
		b.Hitpoints += 90;
		b.MeleeSkill += 20;
		b.MeleeDefense += 20;
		b.RangedDefense += 20;
		b.Initiative += 15;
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
		local axe = this.new("scripts/items/weapons/special/ssu_legendary_axe");
		axe.m.IsDroppedAsLoot = false;
		this.m.Items.equip(axe);
		this.barbarian_madman.assignRandomEquipment();
	}

});
