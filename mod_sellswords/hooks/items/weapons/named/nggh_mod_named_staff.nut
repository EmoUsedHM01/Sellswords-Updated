if (::Is_MC_Exist)
{
	::Mod_Sellswords.HooksMod.hook("scripts/items/weapons/named/nggh_mod_named_staff", function ( q ) {

		::Mod_Sellswords.HookHelper.hookNamedItemToChangeStats(q, function() {
			this.m.RegularDamage = 25;
			this.m.RegularDamageMax = 35;
			this.m.DirectDamageMult = 0.9;
			this.m.DirectDamageAdd = 0.0;
		});

		q.onEquip = @(__original) function()
		{
			__original();
			this.addSkill(this.new("scripts/skills/actives/ssu_staff_sweep"));
		}
	});
}
