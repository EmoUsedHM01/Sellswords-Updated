::SSU.HooksMod.hook("scripts/entity/tactical/humans/legend_manhunter_veteran_ranged", function ( q ) {

	q.assignRandomEquipment = @(__original) function()
	{
		__original();
		::SSU.Firearms.grantEnemyPerks(this);
	}

	q.makeMiniboss = @(__original) function()
	{
		local ret = __original();
		::SSU.Firearms.grantEnemyPerks(this);
		return ret;
	}

});
