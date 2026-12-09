::Mod_Sellswords.HooksMod.hook("scripts/skills/perks/perk_legend_ballistics", function ( q ) {

	// handgonnes no longer gain range from Ballistics
	q.onAfterUpdate = @(__original) function( _properties )
	{
	}

});
