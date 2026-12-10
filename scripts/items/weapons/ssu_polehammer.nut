this.ssu_polehammer <- this.inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.ssu_polehammer";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_polehammer.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_polehammer.Description;
		this.m.Categories = ::Mod_Sellswords.Strings.ssu_polehammer.Categories;
		this.m.IconLarge = "weapons/melee/ssu_refined_polehammer_01.png";
		this.m.Icon = "weapons/melee/ssu_refined_polehammer_01_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "ssu_icon_refined_polehammer_01";
		this.m.Value = 3200;
		this.m.ShieldDamage = 0;
		this.m.Condition = 120.0;
		this.m.ConditionMax = 120.0;
		this.m.StaminaModifier = -16;
		this.m.RangeMin = 1;
		this.m.RangeMax = 2;
		this.m.RangeIdeal = 2;
		this.m.RegularDamage = 55;
		this.m.RegularDamageMax = 80;
		this.m.ArmorDamageMult = 1.85;
		this.m.DirectDamageMult = 0.5;
		this.m.ChanceToHitHead = 5;
	}

	function onEquip()
	{
		this.weapon.onEquip();
		local skill;
		local skill = this.new("scripts/skills/actives/batter_skill");
		this.addSkill(skill);
		local skill = this.new("scripts/skills/actives/demolish_armor_skill");
		this.addSkill(skill);
		::Legends.Actives.grant(this, ::Legends.Active.LegendPryArmor, function ( _skill ) {
			_skill.m.IsPolearm = true;
		});
		::Legends.Actives.grant(this, ::Legends.Active.Impale, function ( _skill ) {
			_skill.m.Icon = "skills/legend_halberd_impale.png";
			_skill.m.IconDisabled = "skills/legend_halberd_impale_bw.png";
			_skill.m.Overlay = "legend_halberd_impale";
			_skill.m.IsIgnoredAsAOO = true;
		});
	}

});

