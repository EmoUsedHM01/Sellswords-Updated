::SSU.HooksMod.hook("scripts/items/shields/named/named_bandit_kite_shield", function( q ) {
	::SSU.HookHelper.hookNamedItemToChangeStats(q, function() {
		this.m.Value = 1050;
		this.m.MeleeDefense = 16;
		this.m.RangedDefense = 27;
	});
});
