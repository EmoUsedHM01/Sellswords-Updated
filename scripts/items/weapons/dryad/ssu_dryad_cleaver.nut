this.ssu_dryad_cleaver <- this.inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.ssu_dryad_cleaver";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_dryad_cleaver.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_dryad_cleaver.Description;
		this.m.IconLarge = "weapons/melee/ssu_dryad_cleaver.png";
		this.m.Icon = "weapons/melee/ssu_dryad_cleaver_70x70.png";
		this.m.WeaponType = this.Const.Items.WeaponType.Cleaver | this.Const.Items.WeaponType.Whip;
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.OneHanded;
		this.m.IsDoubleGrippable = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "ssu_icon_dryad_cleaver";
		this.m.ShieldDamage = 0;
		this.m.Condition = 60.0;
		this.m.ConditionMax = 60.0;
		this.m.StaminaModifier = -6;
		this.m.Value = 450;
		this.m.RegularDamage = 30;
		this.m.RegularDamageMax = 45;
		this.m.ArmorDamageMult = 0.75;
		this.m.DirectDamageMult = 0.35;
	}

	function getTooltip()
	{
		local result = this.weapon.getTooltip();
		result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Mod_Sellswords.Strings.ssu_dryad_cleaver.Tooltip
		});
		return result;
	}

	function onEquip()
	{
		this.weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.Cleave, function ( _skill )
		{
			_skill.m.Icon = "skills/active_177.png";
			_skill.m.IconDisabled = "skills/active_177_sw.png";
			_skill.m.Overlay = "active_177";
		});
		::Legends.Actives.grant(this, ::Legends.Active.Whip, function ( _skill )
		{
			_skill.m.Icon = "skills/active_161.png";
			_skill.m.IconDisabled = "skills/active_161_sw.png";
			_skill.m.Overlay = "active_161";
		});
		::Legends.Actives.grant(this, ::Legends.Active.Disarm);
		::Legends.Actives.grant(this, ::Legends.Active.LegendDebilitate);
	}
	
	function onTurnStart()
	{
		this.m.Condition = this.Math.minf(this.m.ConditionMax, this.m.Condition + 5.0);
	}

});