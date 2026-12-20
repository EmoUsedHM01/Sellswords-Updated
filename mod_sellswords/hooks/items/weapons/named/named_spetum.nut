::SSU.HooksMod.hook("scripts/items/weapons/named/named_spetum", function ( q ) {

	::SSU.HookHelper.hookNamedItemToChangeStats(q, function() {
		this.m.Value = 3000;
		this.m.RegularDamage = 65;
		this.m.RegularDamageMax = 80;
	});
});
