::Mod_Sellswords.HooksMod.hook("scripts/items/ammo/ammo", function ( q ) {

	// true for bags of shot, which turn firearms into precision weapons
	q.isSsuShot <- function()
	{
		return false;
	}

});
