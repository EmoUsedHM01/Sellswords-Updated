::SSU.HooksMod.hook("scripts/items/weapons/named/legend_named_goblin_staff", function ( q ) {

	q.create = @(__original) function()
	{
		__original();

		this.m.RegularDamage = 25;
		this.m.RegularDamageMax = 35;
	}

	::SSU.HookHelper.hookNamedItemToChangeStats(q, function() {
		this.m.DirectDamageMult = 0.9;
	});
});
