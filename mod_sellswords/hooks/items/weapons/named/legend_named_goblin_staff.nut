::Mod_Sellswords.HooksMod.hook("scripts/items/weapons/named/legend_named_goblin_staff", function ( q ) {

	::Mod_Sellswords.HookHelper.hookNamedItemToChangeStats(q, function() {
		this.m.DirectDamageMult = 0.9;
	});
});
