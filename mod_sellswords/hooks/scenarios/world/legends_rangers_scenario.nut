::SSU.HooksMod.hook("scripts/scenarios/world/legends_rangers_scenario", function ( q ) {

	q.create = @(__original) function()
	{
		__original();
		this.m.Description = ::SSU.Strings.legends_rangers_scenario.Description;
	}
	
	q.onBuildPerkTree = @(__original) function( _background )
	{
		this.addScenarioPerk(_background, this.Const.Perks.PerkDefs.Pathfinder, 0);
	}
});
