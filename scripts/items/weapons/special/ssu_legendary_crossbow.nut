this.ssu_legendary_crossbow <- this.inherit("scripts/items/weapons/weapon", {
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

	function isAmountShown()
	{
		return true;
	}

	function getAmountString()
	{
		return this.m.Ammo + "/" + this.m.AmmoMax;
	}

	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.ssu_legendary_crossbow";
		this.m.Name = ::SSU.Strings.ssu_legendary_crossbow.Name;
		this.m.Description = ::SSU.Strings.ssu_legendary_crossbow.Description;
		this.m.IconLarge = "weapons/ranged/ssu_legendary_crossbow.png";
		this.m.Icon = "weapons/ranged/ssu_legendary_crossbow_70x70.png";
		this.m.WeaponType = this.Const.Items.WeaponType.Crossbow;
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.Categories = ::SSU.Strings.ssu_legendary_crossbow.Categories;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.RangedWeapon | this.Const.Items.ItemType.TwoHanded | this.Const.Items.ItemType.Defensive | this.Const.Items.ItemType.Legendary;
		this.m.EquipSound = this.Const.Sound.ArmorLeatherImpact;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.IsIndestructible = true;
		this.m.IsDroppedAsLoot = true;
		this.m.ArmamentIcon = "ssu_legendary_crossbow";
		this.m.Value = 15000;
		this.m.Ammo = 5;
		this.m.AmmoMax = 5;
		this.m.RangeMin = 1;
		this.m.RangeMax = 7;
		this.m.RangeIdeal = 7;
		this.m.Condition = 1.0;
		this.m.ConditionMax = 1.0;
		this.m.StaminaModifier = -10;
		this.m.RegularDamage = 55;
		this.m.RegularDamageMax = 75;
		this.m.ArmorDamageMult = 1.2;
		this.m.DirectDamageMult = 0.6;
	}

	function getBolas()
	{
		local ret = [];

		if (this.getContainer() == null)
			return ret;

		foreach (item in this.getContainer().getAllItemsAtSlot(this.Const.ItemSlot.Bag))
		{
			if (item != null && item.getID() == "weapon.goblin_spiked_balls" && item.getAmmo() > 0)
				ret.push(item);
		}

		return ret;
	}

	function getBagAmmo()
	{
		local ammo = 0;

		foreach (item in this.getBolas())
		{
			ammo += item.getAmmo();
		}

		return ammo;
	}

	function getTotalAmmo()
	{
		return this.m.Ammo + this.getBagAmmo();
	}

	function consumeBola()
	{
		if (this.m.Ammo > 0)
		{
			this.consumeAmmo();
			return;
		}

		local bolas = this.getBolas();

		if (bolas.len() != 0)
			bolas[0].consumeAmmo();
	}

	function getTooltip()
	{
		local result = this.weapon.getTooltip();
		result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/ssu_legendary_weapon.png",
			text = ::SSU.Strings.ssu_legendary_crossbow.Tooltip1
		});
		result.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.ssu_legendary_crossbow.Tooltip2
		});
		result.push({
			id = 8,
			type = "text",
			icon = "ui/icons/ammo.png",
			text = ::SSU.Strings.ssu_legendary_crossbow.Tooltip3
		});
		result.push({
			id = 9,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.ssu_legendary_crossbow.Tooltip4
		});

		if (!this.m.IsLoaded)
		{
			result.push({
				id = 10,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::SSU.Strings.ssu_legendary_crossbow.NotLoaded
			});
		}

		return result;
	}

	function onEquip()
	{
		this.getContainer().getActor().getSkills().add(this.new("scripts/skills/effects/ssu_legendary_crossbow_effect"));
		this.weapon.onEquip();
		this.addSkill(this.new("scripts/skills/actives/ssu_shoot_bolas_skill"));
		this.addSkill(this.new("scripts/skills/actives/ssu_reload_bolas_skill"));
		::Legends.Actives.grant(this, ::Legends.Active.LegendImprovisedStrike);
	}

	function onUnequip()
	{
		this.weapon.onUnequip();
		this.getContainer().getActor().getSkills().removeByID("effects.ssu_legendary_crossbow");
	}

	function onCombatFinished()
	{
		this.weapon.onCombatFinished();
		this.m.IsLoaded = true;
	}

});
