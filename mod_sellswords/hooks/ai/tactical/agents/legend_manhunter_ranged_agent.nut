::Mod_Sellswords.HooksMod.hook("scripts/ai/tactical/agents/legend_manhunter_ranged_agent", function ( q ) {

	q.onAddBehaviors = @(__original) function()
	{
		__original();
		local behavior = this.new("scripts/ai/tactical/behaviors/ai_always_use");
		behavior.m.PossibleSkills = [
			"actives.ssu_take_aim"
		];
		this.addBehavior(behavior);
	}

});
