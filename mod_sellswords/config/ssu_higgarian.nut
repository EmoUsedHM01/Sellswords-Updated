::SSU.Higgarian <- {
	MinibossChance = 10,
	NamedCounterparts = {
		["weapon.named_axe"] = "axe_1h",
		["weapon.named_bardiche"] = "axe_2h",
		["weapon.named_longaxe"] = "axe_polearm",
		["weapon.named_cleaver"] = "cleaver_1h",
		["weapon.named_two_handed_scimitar"] = "cleaver_2h",
		["weapon.named_swordlance"] = "cleaver_polearm",
		["weapon.named_dagger"] = "dagger_1h",
		["weapon.named_estoc"] = "dagger_2h",
		["weapon.named_qatal_dagger"] = "dagger_southern",
		["weapon.named_flail"] = "flail_1h",
		["weapon.named_two_handed_flail"] = "flail_2h",
		["weapon.named_three_headed_flail"] = "flail_3h",
		["weapon.legend_named_flail"] = "flail_polearm",
		["weapon.named_warhammer"] = "hammer_1h",
		["weapon.named_two_handed_hammer"] = "hammer_2h",
		["weapon.named_polehammer"] = "hammer_polearm",
		["weapon.named_mace"] = "mace_1h",
		["weapon.named_two_handed_mace"] = "mace_2h",
		["weapon.named_polemace"] = "mace_polearm",
		["weapon.named_billhook"] = "polearm",
		["weapon.named_spear"] = "spear_1h",
		["weapon.named_sword"] = "sword_1h",
		["weapon.named_greatsword"] = "sword_2h",
		["weapon.named_fencing_sword"] = "sword_fencing",
		["weapon.named_shamshir"] = "sword_southern",
		["weapon.named_battle_whip"] = "whip"
	},

	function replaceNamedWeapon( _actor )
	{
		local weapon = _actor.getMainhandItem();

		if (weapon == null || !(weapon.getID() in this.NamedCounterparts) || ::Math.rand(1, 100) > this.MinibossChance)
			return;

		_actor.getItems().unequip(weapon);
		_actor.getItems().equip(::new("scripts/items/weapons/higgarian/ssu_higgarian_" + this.NamedCounterparts[weapon.getID()]));
	}
};
