this.ssu_captains_tricorn <- this.inherit("scripts/items/legend_helmets/legend_helmet_upgrade", {
	m = {},
	function create()
	{
		this.legend_helmet_upgrade.create();
		this.m.Type = this.Const.Items.HelmetUpgrades.Vanity;
		this.m.ID = "armor.head.ssu_captains_tricorn";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_captains_tricorn.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_captains_tricorn.Description;
		this.m.ArmorDescription = ::Mod_Sellswords.Strings.ssu_captains_tricorn.ArmorDescription;
		this.m.Variants = [
			1,
			2,
			3,
			4,
			5
		];
		this.m.Variant = this.m.Variants[this.Math.rand(0, this.m.Variants.len() - 1)];
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorLeatherImpact;
		this.m.InventorySound = this.Const.Sound.ClothEquip;
		this.m.Value = 100;
		this.m.Condition = 10;
		this.m.ConditionMax = 10;
		this.m.StaminaModifier = 0;
		this.m.Vision = 0;
		this.m.Lower = false;
		this.m.HideHair = false;
		this.m.HideBeard = false;
	}

	function updateVariant()
	{
		local variant = this.m.Variant > 9 ? this.m.Variant : "0" + this.m.Variant;
		this.m.Sprite = "ssu_bust_captains_tricorn_" + variant;
		this.m.SpriteDamaged = "ssu_bust_captains_tricorn_" + variant + "_damaged";
		this.m.SpriteCorpse = "ssu_bust_captains_tricorn_" + variant + "_dead";
		this.m.Icon = "helmets/ssu_inventory_captains_tricorn_" + variant + ".png";
		this.m.IconLarge = this.m.Icon;
		this.m.OverlayIcon = this.m.Icon;
		this.m.OverlayIconLarge = this.m.OverlayIcon;
	}

});
