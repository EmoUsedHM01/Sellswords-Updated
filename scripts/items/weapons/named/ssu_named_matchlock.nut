this.ssu_named_matchlock <- this.inherit("scripts/items/weapons/named/named_weapon", {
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
		this.named_weapon.create();
		this.m.ID = "weapon.ssu_named_matchlock";
		this.m.Variant = this.Math.rand(1, 2);
		this.updateVariant();
		this.m.NameList = this.Const.Strings.HandgonneNames;
		this.m.PrefixList = this.Const.Strings.SouthernPrefix;
		this.m.SuffixList = this.Const.Strings.SouthernSuffix;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_named_matchlock.Description;
		this.m.Categories = ::Mod_Sellswords.Strings.ssu_matchlock.Categories;
		this.m.WeaponType = this.Const.Items.WeaponType.Firearm;
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.RangedWeapon | this.Const.Items.ItemType.Defensive | this.Const.Items.ItemType.TwoHanded;
		this.m.EquipSound = this.Const.Sound.ArmorLeatherImpact;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = true;
		this.m.ShowArmamentIcon = true;
		this.m.Value = 7000;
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
		this.randomizeValues();
	}

	function updateVariant()
	{
		this.m.IconLarge = "weapons/ranged/ssu_matchlock_named_0" + this.m.Variant + ".png";
		this.m.Icon = "weapons/ranged/ssu_matchlock_named_0" + this.m.Variant + "_70x70.png";
		this.m.ArmamentIcon = "ssu_icon_matchlock_named_0" + this.m.Variant;
	}

	function getAmmoID()
	{
		return "ammo.powder";
	}

	function getTooltip()
	{
		local result = this.named_weapon.getTooltip();

		if (!this.m.IsLoaded)
			result.push(::Mod_Sellswords.Firearms.getReloadTooltip(10));

		return result;
	}

	function createRandomName()
	{
		if (!this.m.UseRandomName || this.Math.rand(1, 100) <= 60)
		{
			if (this.m.SuffixList.len() == 0 || this.Math.rand(1, 100) <= 70)
				return this.m.PrefixList[this.Math.rand(0, this.m.PrefixList.len() - 1)] + " " + this.m.NameList[this.Math.rand(0, this.m.NameList.len() - 1)];
			else
				return this.m.NameList[this.Math.rand(0, this.m.NameList.len() - 1)] + " " + this.m.SuffixList[this.Math.rand(0, this.m.SuffixList.len() - 1)];
		}
		else if (this.Math.rand(1, 2) == 1)
			return this.getRandomCharacterName(this.Const.Strings.SouthernNamesLast) + "\'s " + this.m.NameList[this.Math.rand(0, this.m.NameList.len() - 1)];
		else
			return this.getRandomCharacterName(this.Const.Strings.NomadChampionStandalone) + "\'s " + this.m.NameList[this.Math.rand(0, this.m.NameList.len() - 1)];
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		::Mod_Sellswords.Firearms.addMatchlockSkills(this);
	}

	function onCombatFinished()
	{
		this.named_weapon.onCombatFinished();
		this.setLoaded(true);
	}

});
