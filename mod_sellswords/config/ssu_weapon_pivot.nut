::Mod_Sellswords.WeaponPivot <- {
	// the point a lowered weapon turns around when its brush has none, measured from the middle of the weapon sprite
	// this is the point the vanilla spears use
	X = 20,		// pixels towards where the unit is facing
	Y = -45,	// pixels up, so a negative number is below the middle

	Custom = {},

	// weapon sprites whose brush already has a point to turn around
	HasPivot = {
		icon_goblin_spear_01 = true,
		icon_goblin_spear_02 = true,
		icon_goblin_spear_03 = true,
		icon_goblin_weapon_03 = true,
		icon_goblin_weapon_03_named_01 = true,
		icon_legend_battle_glaive_01 = true,
		icon_legend_battle_glaive_02 = true,
		icon_legend_broadhead_spear_01 = true,
		icon_legend_chain_01 = true,
		icon_legend_gladius_01 = true,
		icon_legend_gladius_named_01 = true,
		icon_legend_militia_glaive_01 = true,
		icon_legend_named_glaive_01 = true,
		icon_legend_named_swordstaff_01 = true,
		icon_legend_oxtongue_spear_01 = true,
		icon_legend_parrying_dagger_02 = true,
		icon_legend_parrying_dagger_02_damaged = true,
		icon_legend_slingstaff_01 = true,
		icon_legend_swordstaff_01 = true,
		icon_legend_swordstaff_legendary_01 = true,
		icon_legend_wooden_spear_01 = true,
		icon_mummy_lance_01 = true,
		icon_mummy_lance_named_01 = true,
		icon_named_spear_01 = true,
		icon_named_spear_02 = true,
		icon_named_spear_03 = true,
		icon_named_spear_04 = true,
		icon_named_spear_05 = true,
		icon_named_spear_06 = true,
		icon_spear_01 = true,
		icon_spear_01_1 = true,
		icon_spear_01_2 = true,
		icon_spear_02 = true,
		icon_spear_02_1 = true,
		icon_spear_02_2 = true,
		icon_spear_03 = true,
		icon_spear_03_1 = true,
		icon_spear_03_2 = true,
		icon_spetum_01_1 = true,
		icon_spetum_01_2 = true,
		icon_spetum_01_named_03 = true,
		icon_warfork_01_1 = true,
		icon_warfork_01_2 = true
	}
};

::Mod_Sellswords.WeaponPivot.getName <- function( _brush )
{
	local i = _brush.find("_bloodied");
	return i == null ? _brush : _brush.slice(0, i);
}

// null when the brush turns the weapon around the right point by itself
::Mod_Sellswords.WeaponPivot.get <- function( _brush )
{
	local name = this.getName(_brush);

	if (name in this.HasPivot)
		return null;

	if (name in this.Custom)
		return this.Custom[name];

	return [this.X, this.Y];
}

::Mod_Sellswords.WeaponPivot.getOffset <- function( _pivot, _degrees )
{
	local a = _degrees * 0.0174533;
	local a2 = a * a;
	local sin = a * (1.0 - a2 / 6.0 * (1.0 - a2 / 20.0 * (1.0 - a2 / 42.0)));
	local cos = 1.0 - a2 / 2.0 * (1.0 - a2 / 12.0 * (1.0 - a2 / 30.0));

	return [
		_pivot[0] - (_pivot[0] * cos - _pivot[1] * sin),
		_pivot[1] - (_pivot[0] * sin + _pivot[1] * cos)
	];
}
