::SSU.HooksMod.hook("scripts/skills/actives/aimed_shot", function ( q ) {

	q.create = @(__original) function()
	{
		__original();
		this.m.FatigueCost = 20;
		this.m.ActionPointCost = 6;
	}

	q.onUse = @(__original) function( _user, _targetTile )
	{
		local target = _targetTile.getEntity();
		this.consumeAmmo();
		this.attackEntity(_user, target);

		return true;
	}

});
