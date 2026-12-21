::SSU.HooksMod.hook("scripts/states/world/asset_manager", function ( q ) {

	q.consumeFood = @(__original) function()
	{
		__original();

		if (::SSU.Blade.isOrigin())
			::World.Assets.getOrigin().onNewHour();
	}

});
