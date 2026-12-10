this.ssu_riflemans_cap <- this.inherit("scripts/items/legend_helmets/legend_helmet_upgrade", {
	m = {},
	function create()
	{
		this.legend_helmet_upgrade.create();
		this.m.Type = this.Const.Items.HelmetUpgrades.Vanity;
		this.m.ID = "armor.head.ssu_riflemans_cap";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_arquebusiers_cap.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_arquebusiers_cap.Description;
		this.m.ArmorDescription = ::Mod_Sellswords.Strings.ssu_arquebusiers_cap.ArmorDescription;
		this.m.Variants = [
			1
		];
		this.m.Variant = this.m.Variants[this.Math.rand(0, this.m.Variants.len() - 1)];
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorLeatherImpact;
		this.m.InventorySound = this.Const.Sound.ClothEquip;
		this.m.Value = 1200;
		this.m.Condition = 10;
		this.m.ConditionMax = 10;
		this.m.StaminaModifier = -1;
		this.m.Vision = 1;
		this.m.Lower = false;
		this.m.HideHair = false;
		this.m.HideBeard = false;
	}

	function updateVariant()
	{
		this.m.Sprite = "ssu_bust_arquebusiers_cap";
		this.m.SpriteDamaged = "ssu_bust_arquebusiers_cap_damaged";
		this.m.SpriteCorpse = "ssu_bust_arquebusiers_cap_dead";
		this.m.Icon = "helmets/ssu_inventory_arquebusiers_cap.png";
		this.m.IconLarge = this.m.Icon;
		this.m.OverlayIcon = this.m.Icon;
		this.m.OverlayIconLarge = this.m.OverlayIcon;
	}

	function getTooltip()
	{
		local result = this.legend_helmet_upgrade.getTooltip();
		this.onArmorTooltip(result);
		return result;
	}

	function onArmorTooltip( _result )
	{
		_result.push({
			id = 7,
			type = "text",
			icon = "ui/icons/chance_to_hit_head.png",
			text = ::Mod_Sellswords.Strings.ssu_arquebusiers_cap.Tooltip
		});

		return _result;
	}

	function onUpdateProperties( _properties )
	{
		this.legend_helmet_upgrade.onUpdateProperties(_properties);
		_properties.AggroMult *= 1.4;
	}

});
