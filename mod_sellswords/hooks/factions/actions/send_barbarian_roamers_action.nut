::Mod_Sellswords.HooksMod.hook("scripts/factions/actions/send_barbarian_roamers_action", function ( q ) {

	q.onExecute = @() function( _faction )
	{
		local settlements = [];

		foreach (s in _faction.getSettlements()) {
			if (s.getLastSpawnTime() + this.getTimeBetweenSpawns() > ::Time.getVirtualTimeF()) {
				continue;
			}

			local activeContract = ::World.Contracts.getActiveContract();
			if (activeContract != null && "Destination" in activeContract.m && activeContract.m.Destination == s) {
				continue;
			}

			settlements.push({
				D = s,
				P = 10
			});
		}

		local settlement = this.pickWeightedRandom(settlements);
		settlement.setLastSpawnTimeToNow();
		local difficulty = ::Math.min(settlement.getResources(), ::Math.rand(60, 110) * ::Const.World.Scaling.getDistanceScaling(this, settlement.getTile(), true));
		local hunters = ::Math.rand(1, 100) > 80 - 0.25 * ::Math.min(40, 10 + 10 * (::World.getTime().Days / 50));
		local party = this.getFaction().spawnEntity(settlement.getTile(), hunters ? "Barbarians Hunters" : "Barbarians", false, hunters ? ::Const.World.Spawn.BarbarianHunters : ::Const.World.Spawn.Barbarians, difficulty);
		party.getSprite("banner").setBrush(settlement.getBanner());
		party.setDescription(::Mod_Sellswords.Strings.send_barbarian_roamers_action.Description);
		party.setFootprintType(::Const.World.FootprintsType.Barbarians);
		party.getFlags().set("IsRandomlySpawned", true);
		party.getLoot().ArmorParts = ::Math.rand(0, 5);
		party.getLoot().Medicine = ::Math.rand(0, 3);
		party.getLoot().Ammo = ::Math.rand(10, 30);

		if (::Math.rand(1, 100) <= 25) {
			party.addToInventory("loot/bone_figurines_item");
		}

		if (::Math.rand(1, 100) <= 25) {
			party.addToInventory("loot/bead_necklace_item");
		}

		if (::Math.rand(1, 100) <= 25) {
			party.addToInventory("loot/valuable_furs_item");
		}

		local numFood = ::Math.rand(1, 2);

		for (local i = 0; i < numFood; i++) {
			if (::Math.rand(1, 100) <= 50) {
				party.addToInventory("supplies/cured_venison_item");
			} else {
				party.addToInventory("supplies/roots_and_berries_item");
			}
		}

		local c = party.getController();
		local roam = ::new("scripts/ai/world/orders/roam_order");
		roam.setAllTerrainAvailable();
		roam.setTerrain(::Const.World.TerrainType.Ocean, false);
		roam.setTerrain(::Const.World.TerrainType.Mountains, false);
		roam.setPivot(settlement);
		roam.setAvoidHeat(true);
		roam.setTime(::World.getTime().SecondsPerDay * 2);
		c.addOrder(roam);
		local move = ::new("scripts/ai/world/orders/move_order");
		move.setDestination(settlement.getTile());
		c.addOrder(move);
		c.addOrder(::new("scripts/ai/world/orders/despawn_order"));
		return true;
	}	
});
