this.ssu_higgarian_whip <- this.inherit("scripts/items/weapons/battle_whip", {
	m = {},
	function create()
	{
		this.battle_whip.create();
		this.m.ID = "weapon.ssu_higgarian_whip";
		this.m.Name = ::SSU.text(::SSU.Strings.ssu_higgarian_weapon.Name, this.m.Name);
		this.m.Description = ::SSU.text(::SSU.Strings.ssu_higgarian_weapon.Description, this.m.Description);
		this.m.Value = 2900;
		this.m.RegularDamage = 40;
		this.m.RegularDamageMax = 60;
		this.m.ArmorDamageMult = 0.8;
		this.m.DirectDamageMult = 0.3;
		this.m.IsIndestructible = true;
		this.m.IsDroppedAsLoot = true;
		this.m.Condition = 1.0;
		this.m.ConditionMax = 1.0;
		this.updateVariant();
	}

	function updateVariant()
	{
		this.m.Icon = "weapons/melee/ssu_higgarian_whip_70x70.png";
		this.m.IconLarge = "weapons/melee/ssu_higgarian_whip.png";
		this.m.ArmamentIcon = "ssu_higgarian_whip";
	}

	function getTooltip()
	{
		local ret = this.battle_whip.getTooltip();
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
		this.battle_whip.onEquip();
		::Legends.Effects.grant(this, ::Legends.Effect.SsuHiggarianWeapon);
	}

});
