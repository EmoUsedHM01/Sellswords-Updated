::SSU.HooksMod.hook("scripts/skills/actives/legend_hold_the_line_skill", function ( q ) {

	q.onUse = @(__original) function( _user, _targetTile )
	{
		return ::SSU.HookHelper.commandAllies(this, _user, ::Legends.Effect.LegendHoldingTheLine);
	}

});
