::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/legend_incoming_skill", function ( q ) {

	q.create = @(__original) function()
	{
		__original();

		this.m.ActionPointCost = 4;
	}

	q.onUse = @(__original) function( _user, _targetTile )
	{
		return ::Mod_Sellswords.HookHelper.commandAllies(this, _user, ::Legends.Effect.LegendBracingForImpact);
	}
});	