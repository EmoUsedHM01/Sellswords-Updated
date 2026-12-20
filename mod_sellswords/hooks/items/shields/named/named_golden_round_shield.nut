::SSU.HooksMod.hook("scripts/items/shields/named/named_golden_round_shield", function( q ) {
	::SSU.HookHelper.hookNamedItemToChangeStats(q, function() {
		this.m.Value = 2250;
		this.m.MeleeDefense = 22;
		this.m.RangedDefense = 19;
		this.m.StaminaModifier = -18;
		this.m.Condition = 72;
		this.m.ConditionMax = 72;
	});
});
