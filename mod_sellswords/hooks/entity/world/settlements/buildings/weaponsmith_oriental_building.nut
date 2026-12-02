::Mod_Sellswords.HooksMod.hook("scripts/entity/world/settlements/buildings/weaponsmith_oriental_building", function ( q ) {

	q.fillStash = @( __original ) function(_list, _stash, _priceMult, _allowDamagedEquipment = false)
	{
		_list.extend([
			{
				R = 90,
				P = 1.0,
				S = "weapons/ssu_polemace"
			},
			{
				R = 90,
				P = 1.0,
				S = "weapons/ssu_swordlance"
			}
		]);

		__original(_list, _stash, _priceMult, _allowDamagedEquipment);
	}

});