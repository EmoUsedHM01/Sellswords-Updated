::Mod_Sellswords.HooksMod.hook("scripts/skills/perks/perk_legend_freedom_of_movement", function ( q ) {

	q.onTurnStart <- function()
	{
		::Mod_Sellswords.autoBreakFree(this, 99);
	}

});
