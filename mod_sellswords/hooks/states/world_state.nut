::SSU.HooksMod.hook("scripts/states/world_state", function ( q ) {

	q.startNewCampaign = @(__original) function()
	{
		__original();

		foreach (bro in ::World.getPlayerRoster().getAll())
		{
			::SSU.HookHelper.addSpecialPerks(bro);
		}
	}

});
