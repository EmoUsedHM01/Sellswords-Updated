::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/bandage_ally_skill", function ( q ) {

	q.create = @(__original) function()
	{
		__original();

		this.m.Description = ::Mod_Sellswords.Strings.bandage_ally_skill.Description;
		this.m.ActionPointCost = 4;
		this.m.FatigueCost = 10;
	}
	
	
	q.onVerifyTarget = @(__original) function( _originTile, _targetTile )
	{
		if (__original(_originTile, _targetTile))
			return true;

		if (!this.skill.onVerifyTarget(_originTile, _targetTile))
			return false;

		local actor = this.getContainer().getActor();
		local target = _targetTile.getEntity();

		if (!actor.isAlliedWith(target) || _targetTile.hasZoneOfControlOtherThan(actor.getAlliedFactions()))
			return false;

		return target.getHitpoints() < target.getHitpointsMax();
	}
	

	q.onUse = @( __original ) function( _user, _targetTile )
	{
		local target = _targetTile.getEntity();
		target.setHitpoints(this.Math.min(target.getHitpointsMax(), target.getHitpoints() + 5));
		
		return __original( _user, _targetTile );
	}

});
