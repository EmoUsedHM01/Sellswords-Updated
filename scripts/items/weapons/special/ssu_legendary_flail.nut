this.ssu_legendary_flail <- ::inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.ssu_legendary_flail";
		this.m.Name = ::SSU.Strings.ssu_legendary_flail.Name;
		this.m.Description = ::SSU.Strings.ssu_legendary_flail.Description;
		this.m.IconLarge = "weapons/melee/miasma_flail_01.png";
		this.m.Icon = "weapons/melee/miasma_flail_01_70x70.png";
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = ::Const.ItemSlot.Offhand;
		this.m.Categories = ::SSU.Strings.ssu_legendary_flail.Categories;
		this.m.ItemType = ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.TwoHanded | ::Const.Items.ItemType.Legendary;
		this.m.IsAoE = true;
		this.m.EquipSound = ::Const.Sound.ArmorLeatherImpact;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.IsIndestructible = true;
		this.m.IsDroppedAsLoot = true;
		this.m.ArmamentIcon = "icon_miasma_flail_01";
		this.m.Value = 15000;
		this.m.ShieldDamage = 0;
		this.m.Condition = 1.0;
		this.m.ConditionMax = 1.0;
		this.m.StaminaModifier = -16;
		this.m.RangeMin = 1;
		this.m.RangeMax = 2;
		this.m.RangeIdeal = 2;
		this.m.RegularDamage = 60;
		this.m.RegularDamageMax = 110;
		this.m.ArmorDamageMult = 1.1;
		this.m.DirectDamageMult = 0.3;
		this.m.ChanceToHitHead = 15;
	}

	function getTooltip()
	{
		local result = this.weapon.getTooltip();
		result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/ssu_legendary_weapon.png",
			text = ::SSU.Strings.ssu_legendary_flail.Tooltip1
		});
		result.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.ssu_legendary_flail.Tooltip2
		});
		result.push({
			id = 8,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.ssu_legendary_flail.Tooltip3
		});

		return result;
	}

	function onEquip()
	{
		this.getContainer().getActor().getSkills().add(this.new("scripts/skills/effects/ssu_legendary_flail_effect"));
		this.weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.CenserStrike);
		::Legends.Actives.grant(this, ::Legends.Active.Lash, function ( _skill ) {
			_skill.m.FlailType = ::Legends.FlailType.Pole;
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.CenserCastigate);
	}

	function onUpdateProperties( _properties )
	{
		this.weapon.onUpdateProperties(_properties);
	}

	function onUnequip()
	{
		this.weapon.onUnequip();
		this.getContainer().getActor().getSkills().removeByID("effects.ssu_legendary_flail");
	}

});