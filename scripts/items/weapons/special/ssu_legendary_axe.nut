this.ssu_legendary_axe <- ::inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.ssu_legendary_axe";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_legendary_axe.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_legendary_axe.Description;
		this.m.IconLarge = "weapons/melee/ssu_ice_axe.png"; 
		this.m.Icon = "weapons/melee/ssu_ice_axe_70x70.png";
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.Categories = ::Mod_Sellswords.Strings.ssu_legendary_axe.Categories;
		this.m.ItemType = ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.OneHanded | ::Const.Items.ItemType.Legendary;
		this.m.IsAgainstShields = true;
		this.m.IsDoubleGrippable = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.IsIndestructible = true;
		this.m.IsDroppedAsLoot = true;
		this.m.ArmamentIcon = "ssu_ice_axe";
		this.m.Value = 15000;
		this.m.Condition = 1.0;
		this.m.ConditionMax = 1.0;
		this.m.StaminaModifier = -12;
		this.m.ShieldDamage = 24;
		this.m.RegularDamage = 55;
		this.m.RegularDamageMax = 75;
		this.m.ArmorDamageMult = 1.5;
		this.m.DirectDamageMult = 0.4;
		this.m.ChanceToHitHead = 15;
	}

	function getTooltip()
	{
		local result = this.weapon.getTooltip();
		result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/ssu_legendary_weapon.png",
			text = ::Mod_Sellswords.Strings.ssu_legendary_axe.Tooltip1
		});
		result.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Mod_Sellswords.Strings.ssu_legendary_axe.Tooltip2
		});
		result.push({
			id = 8,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Mod_Sellswords.Strings.ssu_legendary_axe.Tooltip3
		});
		
		return result;
	}

	function onEquip()
	{
		this.getContainer().getActor().getSkills().add(this.new("scripts/skills/effects/ssu_ice_axe_effect"));

		this.weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.Chop, function ( _skill )
		{
			_skill.m.Icon = "skills/ssu_ice_chop.png";
		});

		::Legends.Actives.grant(this, ::Legends.Active.SplitShield, function ( _skill )
		{
			_skill.m.Icon = "skills/ssu_ice_split_shield.png";
			_skill.setApplyAxeMastery(true);
		});
		::Legends.Actives.grant(this, ::Legends.Active.LegendCull, function ( _skill )
		{
			_skill.m.Icon = "skills/ssu_ice_cull.png";
		});
	}

	function onUpdateProperties( _properties )
	{
		this.weapon.onUpdateProperties(_properties);
	}

	function onUnequip()
	{
		this.weapon.onUnequip();
		this.getContainer().getActor().getSkills().removeByID("effects.ssu_ice_axe");
	}

});