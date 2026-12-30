this.ssu_higgarian_sword_2h <- this.inherit("scripts/items/weapons/greatsword", {
	m = {},
	function create()
	{
		this.greatsword.create();
		this.m.ID = "weapon.ssu_higgarian_sword_2h";
		this.m.Name = ::SSU.text(::SSU.Strings.ssu_higgarian_weapon.Name, this.m.Name);
		this.m.Description = ::SSU.text(::SSU.Strings.ssu_higgarian_weapon.Description, this.m.Description);
		this.m.Value *= 2;
		this.m.IsIndestructible = true;
		this.m.IsDroppedAsLoot = true;
		this.m.Condition = 1.0;
		this.m.ConditionMax = 1.0;
		this.updateVariant();
	}

	function updateVariant()
	{
		this.m.Icon = "weapons/melee/ssu_higgarian_sword_2h_70x70.png";
		this.m.IconLarge = "weapons/melee/ssu_higgarian_sword_2h.png";
		this.m.ArmamentIcon = "ssu_higgarian_sword_2h";
	}

	function getTooltip()
	{
		local ret = this.greatsword.getTooltip();
		ret.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.ssu_higgarian_weapon.Tooltip1
		});
		ret.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.ssu_higgarian_weapon.Tooltip2
		});
		return ret;
	}

	function onEquip()
	{
		this.greatsword.onEquip();
		::Legends.Effects.grant(this, ::Legends.Effect.SsuHiggarianWeapon);
	}

});
