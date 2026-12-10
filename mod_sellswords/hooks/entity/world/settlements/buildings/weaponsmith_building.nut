::Mod_Sellswords.HooksMod.hook("scripts/entity/world/settlements/buildings/weaponsmith_building", function ( q ) {

	q.fillStash = @( __original ) function(_list, _stash, _priceMult, _allowDamagedEquipment = false)
	{
		_list.extend([
			{
				R = 40,
				P = 1.0,
				S = "weapons/ssu_matchlock"
			},
			{
				R = 99,
				P = 1.0,
				S = "weapons/named/ssu_named_matchlock"
			},
			{
				R = 60,
				P = 1.0,
				S = "weapons/ssu_flintlocks"
			},
			{
				R = 50,
				P = 1.0,
				S = "weapons/ssu_flintlock"
			},
			{
				R = 30,
				P = 1.0,
				S = "ammo/ssu_lead_shot"
			},
			{
				R = 50,
				P = 1.0,
				S = "ammo/ssu_tungsten_shot"
			},
			{
				R = 95,
				P = 1.0,
				S = "weapons/ssu_polehammer"
			},
			{
				R = 95,
				P = 1.0,
				S = "weapons/ssu_longaxe"
			},
			{
				R = 95,
				P = 1.0,
				S = "weapons/ssu_ranged_flail"
			},
			{
				R = 97,
				P = 2.0,
				S = "weapons/named/legend_named_military_goedendag"
			},
			{
				R = 98,
				P = 2.0,
				S = "weapons/named/legend_named_northern_sling"
			}
		]);

		__original(_list, _stash, _priceMult, _allowDamagedEquipment);
	}

});