::SSU.HooksMod.hook("scripts/scenarios/world/legends_troupe_scenario", function ( q ) {

	q.create = @(__original) function()
	{
		__original();
		this.m.Difficulty = 3;
		this.m.Description = ::SSU.Strings.legends_troupe_scenario.Description;
	}

	q.onSpawnAssets = @(__original) function()
	{
		__original();

		foreach (bro in this.World.getPlayerRoster().getAll())
		{
			bro.setVeteranPerks(2);
		}
	}
});
