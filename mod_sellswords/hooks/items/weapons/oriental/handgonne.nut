::SSU.HooksMod.hook("scripts/items/weapons/oriental/handgonne", function ( q ) {
	
	q.create = @(__original) function()
	{
		__original();

		this.m.RegularDamage = 45;
		this.m.RegularDamageMax = 80;
		this.m.ArmorDamageMult = 1;
	}

	q.onEquip = @(__original) function()
	{
		__original();
		::Legends.Actives.grant(this, ::Legends.Active.SsuFireShell);
		::Legends.Actives.grant(this, ::Legends.Active.LegendImprovisedStrike);
	}
});	
