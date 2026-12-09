::Mod_Sellswords.HooksMod.hook("scripts/items/weapons/named/named_handgonne", function ( q ) {

	::Mod_Sellswords.HookHelper.hookNamedItemToChangeStats(q, function() {
		local baseWeapon = this.new("scripts/items/weapons/oriental/handgonne");
		this.m.RegularDamage = baseWeapon.m.RegularDamage;
		this.m.RegularDamageMax = baseWeapon.m.RegularDamageMax;
		this.m.ArmorDamageMult = baseWeapon.m.ArmorDamageMult;
		this.m.DirectDamageMult = baseWeapon.m.DirectDamageMult;
		this.m.DirectDamageAdd = baseWeapon.m.DirectDamageAdd;
		this.m.StaminaModifier = baseWeapon.m.StaminaModifier;
		this.m.Value = 5000;
	});

	q.onEquip = @(__original) function()
	{
		__original();
		this.addSkill(::new("scripts/skills/actives/ssu_fire_shell"));
		::Legends.Actives.grant(this, ::Legends.Active.LegendImprovisedStrike);
	}
});
