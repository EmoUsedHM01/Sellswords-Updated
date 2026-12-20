::SSU.HooksMod.hookTree("scripts/scenarios/world/starting_scenario", function ( q ) {

	if (!q.contains("onUpdateDraftList"))
		return;

	// the scenario is asked last when a settlement puts its recruit pool together
	q.onUpdateDraftList = @(__original) function ( _list )
	{
		__original(_list);
		::SSU.HookHelper.addSellswordsToDraftList(_list);
	}

});
