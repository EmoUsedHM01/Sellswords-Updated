::Legends.Scenarios.addGroup(::SSU.Strings.ssu_scenarios.Group, {
	["scenario.ssu_sellswords"] = 0,
	["scenario.ssu_dryad"] = 1,
	["scenario.ssu_necro_lorekeeper"] = 2,
	["scenario.ssu_blade"] = 3
});

::SSU.Blade <- {
	ScenarioID = "scenario.ssu_blade",
	BackgroundID = "background.ssu_the_blade",

	function isOrigin()
	{
		return ("State" in ::World) && ::World.State != null && ::World.Assets.getOrigin() != null && ::World.Assets.getOrigin().getID() == this.ScenarioID;
	}

	function isSwordmasterBackground( _background )
	{
		return _background != null && (_background.getID() == this.BackgroundID || _background.getID() == "background.swordmaster");
	}

	function isSwordmaster( _bro )
	{
		if (_bro.getBackground() == null)
			return false;

		return this.isSwordmasterBackground(_bro.getBackground()) || ::Legends.Backgrounds.has(_bro, ::Legends.Background.LegendBladedancer);
	}

	function isHoldingBlade( _actor )
	{
		local weapon = _actor.getMainhandItem();

		if (weapon == null)
			return false;

		if (weapon.isWeaponType(::Const.Items.WeaponType.Sword) || weapon.isWeaponType(::Const.Items.WeaponType.Cleaver))
			return true;

		return weapon.isWeaponType(::Const.Items.WeaponType.Dagger) && weapon.isItemType(::Const.Items.ItemType.TwoHanded);
	}
};
