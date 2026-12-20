::SSU.HooksMod.hook("scripts/items/shields/named/named_red_white_shield", function( q ) {
	::SSU.HookHelper.hookNamedItemToChangeStats(q, function() {
		this.m.Value = 1200;
		this.m.MeleeDefense = 16;
		this.m.RangedDefense = 27;
	});
});
