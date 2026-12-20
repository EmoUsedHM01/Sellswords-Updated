::SSU.HooksMod.hook("scripts/items/shields/named/named_undead_kite_shield", function( q ) {
	::SSU.HookHelper.hookNamedItemToChangeStats(q, function() {
		this.m.MeleeDefense = 16;
		this.m.RangedDefense = 27;
	});
});
