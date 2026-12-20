::SSU.HooksMod.hook("scripts/items/shields/named/named_undead_heater_shield", function( q ) {
	::SSU.HookHelper.hookNamedItemToChangeStats(q, function() {
		this.m.Value = 900;
		this.m.MeleeDefense = 22;
		this.m.RangedDefense = 16;
	});
});
