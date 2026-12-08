::Mod_Sellswords.HooksMod.hook("scripts/items/weapons/named/legend_named_staff_vala", function ( q ) {

	// this one has fixed stats, it is never randomized
	q.create = @(__original) function()
	{
		__original();

		this.m.RegularDamage = 30;
		this.m.RegularDamageMax = 40;
		this.m.DirectDamageMult = 0.9;
		this.m.DirectDamageAdd = 0.0;
	}
});
