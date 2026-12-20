::SSU.HooksMod.hook("scripts/skills/actives/legend_push_forward_skill", function ( q ) {

	q.onUse = @(__original) function( _user, _targetTile )
	{
		return ::SSU.HookHelper.commandAllies(this, _user, ::Legends.Effect.LegendPushingForward);
	}

});
