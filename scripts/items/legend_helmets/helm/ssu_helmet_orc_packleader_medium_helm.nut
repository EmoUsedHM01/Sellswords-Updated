this.ssu_helmet_orc_packleader_medium_helm <- this.inherit("scripts/items/legend_helmets/legend_helmet_upgrade", {
	m = {},
	function create()
	{
		this.legend_helmet_upgrade.create();
		this.m.Type = this.Const.Items.HelmetUpgrades.Helm;
		this.m.ID = "armor.head.ssu_helmet_orc_packleader_medium_helm";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_helmet_orc_packleader_medium_helm_helm.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_helmet_orc_packleader_medium_helm_helm.Description;
		this.m.ArmorDescription = this.m.Description;
		this.m.Variants = [
			1,
			2
		];
		this.m.Variant = this.m.Variants[this.Math.rand(0, this.m.Variants.len() - 1)];
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorChainmailImpact;
		this.m.InventorySound = this.Const.Sound.ArmorChainmailImpact;
		this.m.Value = 2000;
		this.m.Condition = 300;
		this.m.ConditionMax = 300;
		this.m.StaminaModifier = -33;
		this.m.Vision = -3;
		this.m.HideHair = true;
		this.m.HideBeard = false;
		this.m.ItemType = this.m.ItemType;
	}

	function updateVariant()
	{
		this.m.Sprite = "ssu_bust_orc_packleader_helmet_05";
		this.m.SpriteDamaged = "ssu_bust_orc_packleader_helmet_05_damaged";
		this.m.SpriteCorpse = "ssu_bust_orc_packleader_helmet_05_dead";
		this.m.Icon = "helmets/ssu_inventory_named_conic_helmet.png";
		this.m.IconLarge = this.m.Icon;
		this.m.OverlayIcon = this.m.Icon;
		this.m.OverlayIconLarge = this.m.OverlayIcon;
	}

});

