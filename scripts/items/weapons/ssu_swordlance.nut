this.ssu_swordlance <- this.inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.ssu_swordlance";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_swordlance.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_swordlance.Description;
		this.m.Categories = ::Mod_Sellswords.Strings.ssu_swordlance.Categories;
		this.m.IconLarge = "weapons/melee/ssu_refined_swordlance_01.png";
		this.m.Icon = "weapons/melee/ssu_refined_swordlance_01_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.IsAoE = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "ssu_icon_refined_swordlance_01";
		this.m.Value = 3000;
		this.m.ShieldDamage = 0;
		this.m.Condition = 96.0;
		this.m.ConditionMax = 96.0;
		this.m.StaminaModifier = -16;
		this.m.RangeMin = 1;
		this.m.RangeMax = 2;
		this.m.RangeIdeal = 2;
		this.m.RegularDamage = 65;
		this.m.RegularDamageMax = 90;
		this.m.ArmorDamageMult = 1;
		this.m.DirectDamageMult = 0.3;
	}

	function onEquip()
	{
		this.weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.Strike, function ( _skill )
		{
			_skill.m.Icon = "skills/active_200.png";
			_skill.m.IconDisabled = "skills/active_200_sw.png";
			_skill.m.Overlay = "active_200";
		});
		::Legends.Actives.grant(this, ::Legends.Active.Reap, function ( _skill )
		{
			_skill.m.Icon = "skills/active_201.png";
			_skill.m.IconDisabled = "skills/active_201_sw.png";
			_skill.m.Overlay = "active_201";
		});
		::Legends.Actives.grant(this, ::Legends.Active.Decapitate, function ( _skill ) {
			_skill.m.IsScytheDecapitate = true;
		});
		::Legends.Actives.grant(this, ::Legends.Active.LegendExsanguinate, function ( _skill ) {
			_skill.m.IsScytheExsanguinate = true;
		});
	}

});

