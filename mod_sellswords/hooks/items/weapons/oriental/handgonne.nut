::Mod_Sellswords.HooksMod.hook("scripts/items/weapons/oriental/handgonne", function ( q ) {
	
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
		this.addSkill(::new("scripts/skills/actives/ssu_fire_shell"));
		::Legends.Actives.grant(this, ::Legends.Active.LegendImprovisedStrike);
	}
});	
