::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/legend_hold_the_line_skill", function ( q ) {

	q.onUse = @(__original) function( _user, _targetTile )
	{
		return ::Mod_Sellswords.HookHelper.commandAllies(this, _user, ::Legends.Effect.LegendHoldingTheLine);
	}

});
