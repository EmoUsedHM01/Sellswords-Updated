::Mod_Sellswords.HooksMod.hook("scripts/entity/tactical/humans/legend_manhunter_veteran_ranged", function ( q ) {

	q.assignRandomEquipment = @(__original) function()
	{
		__original();
		::Mod_Sellswords.Firearms.grantEnemyPerks(this);
	}

	q.makeMiniboss = @(__original) function()
	{
		local ret = __original();
		::Mod_Sellswords.Firearms.grantEnemyPerks(this);
		return ret;
	}

});
