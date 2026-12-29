this.ssu_named_orc_axe_infantry <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.ssu_named_orc_axe_infantry";
		this.m.NameList = this.Const.Strings.CleaverNames;
		this.m.UseRandomName = false;		
		this.m.Description = ::SSU.Strings.ssu_named_orc_axe_infantry.Description;
		this.m.IconLarge = "weapons/melee/ssu_orc_axe_named_04.png";
		this.m.Icon = "weapons/melee/ssu_orc_axe_named_04_70x70.png";
		this.m.WeaponType = this.Const.Items.WeaponType.Axe;
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.OneHanded;
		this.m.IsDoubleGrippable = true;		
		this.m.IsAoE = false;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "ssu_orc_axe";
		this.m.Value = 3000;
		this.m.ShieldDamage = 32;
		this.m.Condition = 68.0;
		this.m.ConditionMax = 68.0;
		this.m.StaminaModifier = -18;
		this.m.RegularDamage = 45;
		this.m.RegularDamageMax = 65;
		this.m.Ammo = 1;
		this.m.AmmoMax = 1;
		this.m.AmmoCost = 5;
		this.m.ArmorDamageMult = 1.2;
		this.m.DirectDamageMult = 0.35;
		this.m.ChanceToHitHead = 0;
		this.m.FatigueOnSkillUse = 5;
		this.randomizeValues();
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		local skill;
		::Legends.Actives.grant(this, ::Legends.Active.SplitMan, function ( _skill )
		{
			_skill.m.DirectDamageMult = this.m.DirectDamageMult;		
			_skill.m.ActionPointCost = 5;
			_skill.m.IsOrcWeapon = true;
			_skill.m.infantry = 1;
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.Chop, function ( _skill )
		{
			_skill.m.DirectDamageMult = this.m.DirectDamageMult;	
			_skill.m.infantry = true;			
			_skill.m.IsOrcWeapon = true;
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.SplitShield, function ( _skill )
		{
			_skill.m.ActionPointCost = 6;		
			_skill.setApplyAxeMastery(true);
		});
		::Legends.Actives.grant(this, ::Legends.Active.LegendCull);
		::Legends.Actives.grant(this, ::Legends.Active.LegendThrowBackupAxe);
	}

	function onDeserialize( _in )
	{
		this.named_weapon.onDeserialize(_in);

		if (this.m.AmmoMax == 0)
		{
			this.m.AmmoMax = 1;
			this.m.Ammo = 1;
		}
	}

	function onUpdateProperties( _properties )
	{
		this.weapon.onUpdateProperties(_properties);
	}

});
