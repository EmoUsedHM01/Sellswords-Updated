this.ssu_matchlock <- this.inherit("scripts/items/weapons/weapon", {
	m = {
		IsLoaded = true
	},
	function isLoaded()
	{
		return this.m.IsLoaded;
	}

	function setLoaded( _l )
	{
		this.m.IsLoaded = _l;
	}

	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.ssu_matchlock";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_matchlock.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_matchlock.Description;
		this.m.Categories = ::Mod_Sellswords.Strings.ssu_matchlock.Categories;
		this.m.WeaponType = this.Const.Items.WeaponType.Firearm;
		this.m.IconLarge = "weapons/ranged/ssu_matchlock.png";
		this.m.Icon = "weapons/ranged/ssu_matchlock_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.RangedWeapon | this.Const.Items.ItemType.Defensive | this.Const.Items.ItemType.TwoHanded;
		this.m.EquipSound = this.Const.Sound.ArmorLeatherImpact;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = true;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "ssu_icon_matchlock";
		this.m.Value = 3250;
		this.m.RangeMin = 1;
		this.m.RangeMax = 8;
		this.m.RangeIdeal = 8;
		this.m.StaminaModifier = -14;
		this.m.Condition = 75.0;
		this.m.ConditionMax = 75.0;
		this.m.RegularDamage = 55;
		this.m.RegularDamageMax = 75;
		this.m.ArmorDamageMult = 0.2;
		this.m.DirectDamageMult = 0.8;
	}

	function getAmmoID()
	{
		return "ammo.powder";
	}

	function getTooltip()
	{
		local result = this.weapon.getTooltip();

		if (!this.m.IsLoaded)
			result.push(::Mod_Sellswords.Firearms.getReloadTooltip(10));

		return result;
	}

	function onEquip()
	{
		this.weapon.onEquip();
		::Mod_Sellswords.Firearms.addMatchlockSkills(this);
	}

	function onCombatFinished()
	{
		this.weapon.onCombatFinished();
		this.setLoaded(true);
	}

});
