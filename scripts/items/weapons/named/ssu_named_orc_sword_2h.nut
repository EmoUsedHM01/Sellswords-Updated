this.ssu_named_orc_sword_2h <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {
		StunChance = 15
	},
	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.ssu_named_orc_sword_2h";
		this.m.NameList = this.Const.Strings.CleaverNames;
		this.m.UseRandomName = false;		
		this.m.Description = ::Mod_Sellswords.Strings.ssu_named_orc_sword_2h.Description;
		this.m.IconLarge = "weapons/melee/ssu_named_orc_cleaver_2h.png";
		this.m.Icon = "weapons/melee/ssu_named_orc_cleaver_2h_70x70.png";
		this.m.WeaponType = this.Const.Items.WeaponType.Sword;
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.IsAoE = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "ssu_orc_cleaver";
		this.m.Value = 3200;
		this.m.ShieldDamage = 32;
		this.m.Condition = 64.0;
		this.m.ConditionMax = 64.0;
		this.m.StaminaModifier = -26;
		this.m.RegularDamage = 80;
		this.m.RegularDamageMax = 100;
		this.m.ArmorDamageMult = 1;
		this.m.DirectDamageMult = 0.25;			
		this.m.ChanceToHitHead = 10;
		this.m.FatigueOnSkillUse = 5;
		this.randomizeValues();
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.OverheadStrike, function ( _skill )
		{
			_skill.setStunChance(this.m.StunChance);
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.Slash, function ( _skill )
		{
			_skill.m.isBunt = true;			
			_skill.m.Name = ::Mod_Sellswords.Strings.ssu_named_orc_sword_2h.Name;		
			_skill.m.Icon = "skills/ssu_active_bunt.png";
			_skill.m.IconDisabled = "skills/ssu_active_bunt_sw.png";		
			_skill.m.Overlay = "ssu_bunt";
			_skill.m.FatigueCost = 13;	
			_skill.m.DirectDamageMult = this.m.DirectDamageMult;		
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.SplitShield);
		::Legends.Actives.grant(this, ::Legends.Active.LegendHalfsword, function ( _skill ) {
			_skill.m.IsGreatHalfsword = true;
		});
		::Legends.Actives.grant(this, ::Legends.Active.Hammer, function ( _skill ) {
			_skill.m.IsMordhau = true;
			_skill.m.IsGreatMordhau = true;
		});
	}

});

