this.ssu_flintlocks <- this.inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.ssu_flintlocks";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_flintlocks.Name1;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_flintlocks.Description;
		this.m.Categories = ::Mod_Sellswords.Strings.ssu_flintlocks.Categories;
		this.m.WeaponType = this.Const.Items.WeaponType.Firearm;
		this.m.IconLarge = "weapons/ranged/ssu_flintlocks.png";
		this.m.Icon = "weapons/ranged/ssu_flintlocks_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.RangedWeapon | this.Const.Items.ItemType.Defensive | this.Const.Items.ItemType.OneHanded | this.Const.Items.ItemType.Ammo;
		this.m.EquipSound = this.Const.Sound.ArmorLeatherImpact;
		this.m.AddGenericSkill = true;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "ssu_icon_flintlocks";
		this.m.Value = 3750;
		this.m.Ammo = 5;
		this.m.AmmoMax = 5;
		this.m.AmmoCost = 1;
		this.m.RangeMin = 1;
		this.m.RangeMax = 5;
		this.m.RangeIdeal = 5;
		this.m.StaminaModifier = -16;
		this.m.Condition = 60.0;
		this.m.ConditionMax = 60.0;
		this.m.RegularDamage = 35;
		this.m.RegularDamageMax = 55;
		this.m.ArmorDamageMult = 0.2;
		this.m.DirectDamageMult = 0.8;
	}

	function getAmmoID()
	{
		return "ammo.powder";
	}

	function isAmountShown()
	{
		return true;
	}

	function getAmountString()
	{
		return this.m.Ammo + "/" + this.m.AmmoMax;
	}

	function isLoaded()
	{
		return this.m.Ammo > 0;
	}

	function isFullyLoaded()
	{
		return this.m.Ammo >= this.m.AmmoMax;
	}

	// no setLoaded on purpose, Legends unloads every bag item that has one when a battle starts
	function loadPistol()
	{
		this.setAmmo(this.Math.min(this.m.AmmoMax, this.m.Ammo + 1));
	}

	function setAmmo( _a )
	{
		this.weapon.setAmmo(_a);

		if (this.m.Ammo > 0)
		{
			this.m.Name = ::Mod_Sellswords.Strings.ssu_flintlocks.Name1;
			this.m.IconLarge = "weapons/ranged/ssu_flintlocks.png";
			this.m.ShowArmamentIcon = true;
		}
		else
		{
			this.m.Name = ::Mod_Sellswords.Strings.ssu_flintlocks.Name2;
			this.m.IconLarge = "weapons/ranged/ssu_flintlocks_empty.png";
			this.m.ShowArmamentIcon = false;
		}

		this.updateAppearance();
	}

	function onEquip()
	{
		this.weapon.onEquip();
		this.addSkill(this.new("scripts/skills/actives/ssu_fire_shot"));
		this.addSkill(this.new("scripts/skills/actives/ssu_rapid_shots"));
		::Legends.Actives.grant(this, ::Legends.Active.ReloadHandgonne);
	}

	function onDeserialize( _in )
	{
		this.weapon.onDeserialize(_in);

		// saves from before these had durability hold 1
		if (this.m.Condition <= 1.0)
			this.m.Condition = this.m.ConditionMax;
	}

});
