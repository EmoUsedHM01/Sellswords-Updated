this.ssu_legendary_sling <- this.inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.ssu_legendary_sling";
		this.m.Name = ::SSU.Strings.ssu_legendary_sling.Name;
		this.m.Description = ::SSU.Strings.ssu_legendary_sling.Description;
		this.m.IconLarge = "weapons/ranged/ssu_legendary_sling.png";
		this.m.Icon = "weapons/ranged/ssu_legendary_sling_70x70.png";
		this.m.WeaponType = this.Const.Items.WeaponType.Sling;
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.Categories = ::SSU.Strings.ssu_legendary_sling.Categories;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.RangedWeapon | this.Const.Items.ItemType.OneHanded | this.Const.Items.ItemType.Legendary;
		this.m.EquipSound = this.Const.Sound.ArmorLeatherImpact;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.IsIndestructible = true;
		this.m.IsDroppedAsLoot = true;
		this.m.ArmamentIcon = "ssu_legendary_sling";
		this.m.Value = 15000;
		this.m.RangeMin = 2;
		this.m.RangeMax = 6;
		this.m.RangeIdeal = 6;
		this.m.Condition = 1.0;
		this.m.ConditionMax = 1.0;
		this.m.StaminaModifier = -3;
		this.m.RegularDamage = 45;
		this.m.RegularDamageMax = 60;
		this.m.ArmorDamageMult = 0.9;
		this.m.DirectDamageMult = 0.5;
		this.m.ChanceToHitHead = 15;
	}

	function getTooltip()
	{
		local result = this.weapon.getTooltip();
		result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/ssu_legendary_weapon.png",
			text = ::SSU.Strings.ssu_legendary_sling.Tooltip1
		});
		result.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.ssu_legendary_sling.Tooltip2
		});
		result.push({
			id = 8,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.ssu_legendary_sling.Tooltip3
		});
		result.push({
			id = 9,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.ssu_legendary_sling.Tooltip4
		});

		return result;
	}

	function onEquip()
	{
		this.weapon.onEquip();
		this.addSkill(this.new("scripts/skills/actives/ssu_afarit_stone_skill"));
	}

	function onCombatStarted()
	{
		if (!this.isEquipped())
			return;

		local actor = this.getContainer().getActor();

		if (!actor.isPlacedOnMap())
			return;

		local tiles = [];
		this.Tactical.queryTilesInRange(actor.getTile(), 1, 3, false, [], function ( _tile, _tiles )
		{
			if (_tile.IsEmpty)
				_tiles.push(_tile);
		}, tiles);

		if (tiles.len() == 0)
			return;

		local tile = tiles[this.Math.rand(0, tiles.len() - 1)];
		local ifrit = this.Tactical.spawnEntity("scripts/entity/tactical/enemies/ssu_afarit_ifrit_medium", tile.Coords.X, tile.Coords.Y);
		ifrit.setFaction(actor.getFaction() == this.Const.Faction.Player ? this.Const.Faction.PlayerAnimals : actor.getFaction());
	}

});
