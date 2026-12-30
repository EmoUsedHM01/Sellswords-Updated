::SSU.HooksMod.hook("scripts/entity/world/settlements/buildings/weaponsmith_oriental_building", function ( q ) {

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

		foreach (name in [
			"cleaver_2h",
			"cleaver_polearm",
			"dagger_southern",
			"mace_polearm",
			"spear_1h",
			"sword_southern",
			"whip"
		])
		{
			_list.push({
				R = 99,
				P = 1.0,
				S = "weapons/higgarian/ssu_higgarian_" + name
			});
		}

		__original(_list, _stash, _priceMult, _allowDamagedEquipment);
	}

});