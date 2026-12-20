::SSU.HooksMod.hook("scripts/items/weapons/named/named_two_handed_flail", function ( q ) {

	::SSU.HookHelper.hookNamedItemToChangeStats(q, function() {
		this.m.DirectDamageMult = 0.4;
	});
});
