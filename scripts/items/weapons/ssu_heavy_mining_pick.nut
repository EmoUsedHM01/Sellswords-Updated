this.ssu_heavy_mining_pick <- this.inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.heavy_mining_pick";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_heavy_mining_pick.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_heavy_mining_pick.Description;
		this.m.Categories = ::Mod_Sellswords.Strings.ssu_heavy_mining_pick.Categories;
		this.m.IconLarge = "weapons/melee/ssu_two_handed_miners_pick.png";
		this.m.Icon = "weapons/melee/ssu_two_handed_miners_pick_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "ssu_pickaxe_two_handed";
		this.m.Value = 500;
		this.m.ShieldDamage = 0;
		this.m.Condition = 80.0;
		this.m.ConditionMax = 80.0;
		this.m.StaminaModifier = -12;
		this.m.RegularDamage = 35;
		this.m.RegularDamageMax = 55;
		this.m.ArmorDamageMult = 1.3;
		this.m.DirectDamageMult = 0.7;
		this.m.FatigueOnSkillUse = 1;
	}

	function onEquip()
	{
		this.weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.Smite, function ( _skill )
		{
			_skill.m.Icon = "skills/active_60.png";
			_skill.m.IconDisabled = "skills/active_60_sw.png";
			_skill.m.Overlay = "active_60";
		});
		::Legends.Actives.grant(this, ::Legends.Active.CrushArmor, function ( _skill )
		{
			_skill.m.Icon = "skills/active_59.png";
			_skill.m.IconDisabled = "skills/active_59_sw.png";
			_skill.m.ActionPointCost = 6;
			_skill.m.Overlay = "active_59";
		});
	}

});