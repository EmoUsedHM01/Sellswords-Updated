this.ssu_oasis_paradise_location <- ::inherit("scripts/entity/world/location", {
	m = {},
	function getDescription()
	{
		return ::SSU.Strings.ssu_oasis_paradise_location.Text;
	}

	function create()
	{
		this.location.create();
		this.m.Name = ::SSU.Strings.ssu_oasis_paradise_location.Name;
		this.m.TypeID = "location.ssu_oasis_paradise";
		this.m.LocationType = ::Const.World.LocationType.Lair | ::Const.World.LocationType.Unique;
		this.m.IsShowingDefenders = false;
		this.m.IsShowingBanner = false;
		this.m.IsAttackable = true;
		this.m.VisibilityMult = 1.0;
		this.m.Resources = 500;
		this.m.OnEnter = "event.location.ssu_oasis_paradise_enter";
	}

	function onSpawned()
	{
		::logInfo("Built Legendary Nomad location");
		this.location.onSpawned();
	}

	function onDiscovered()
	{
		this.location.onDiscovered();
		::World.Flags.increment("LegendaryLocationsDiscovered", 1);

		if (::World.Flags.get("LegendaryLocationsDiscovered") >= 10)
			this.updateAchievement("FamedExplorer", 1, 1);
	}

	function onDropLootForPlayer( _lootTable )
	{
		this.location.onDropLootForPlayer(_lootTable);
		this.dropMoney(::Math.rand(500, 1500), _lootTable);
		this.dropTreasure(::Math.rand(8, 12), [
			"loot/glittering_rock_item",
			"trade/uncut_gems_item",
			"trade/incense_item",
			"trade/silk_item",
			"loot/ancient_gold_coins_item"
		], _lootTable);
	}

	function onInit()
	{
		this.location.onInit();
		local body = this.addSprite("body");
		body.setBrush("ssu_world_nomad_legendary_location");
	}

});
