::Mod_Sellswords.HooksMod.hook("scripts/factions/actions/send_undead_ambushers_action", function ( q ) {

	q.onExecute = @() function( _faction )
	{
		local settlements = [];

		foreach (s in _faction.getSettlements()) {
			if (s.getLastSpawnTime() + this.getTimeBetweenSpawns() > ::Time.getVirtualTimeF() || s.getFlags().get("isContractLocation")) {
				continue;
			}

			settlements.push({
				D = s,
				P = 10
			});
		}

		if (settlements.len() == 0) {
			return;
		}

		local settlement = this.pickWeightedRandom(settlements);
		settlement.setLastSpawnTimeToNow();
		local difficulty = ::Math.rand(75, 120) * this.getScaledDifficultyMult() * ::Const.World.Scaling.getDistanceScaling(this, settlement.getTile(), true) * (::World.FactionManager.isUndeadScourge() ? (::Legends.isLegendaryDifficulty() ? 1.2 : 1.1) : 1.0);
		local party = _faction.spawnEntity(settlement.getTile(), "Undead", false, ::World.getTime().Days >= 150 ? ::Const.World.Spawn.SsuUndeadScourgeenhanced : ::Const.World.Spawn.UndeadScourge, difficulty);
		party.getSprite("banner").setBrush(settlement.getBanner());
		party.setDescription(::Mod_Sellswords.Strings.send_undead_ambushers_action.Description);
		party.setFootprintType(::Const.World.FootprintsType.Undead);
		party.setSlowerAtNight(false);
		party.setUsingGlobalVision(false);
		party.setLooting(false);
		party.getFlags().set("IsRandomlySpawned", true);
		party.getLoot().ArmorParts = ::Math.rand(0, 15);
		local r = ::Math.rand(1, 3);

		if (r == 1) {
			party.addToInventory("loot/signet_ring_item");
		}

		local c = party.getController();
		c.getBehavior(::Const.World.AI.Behavior.ID.Flee).setEnabled(false);
		c.addOrder(::new("scripts/ai/world/orders/ambush_order"));
		local move = ::new("scripts/ai/world/orders/move_order");
		move.setDestination(settlement.getTile());
		c.addOrder(move);
		c.addOrder(::new("scripts/ai/world/orders/despawn_order"));
		return true;
	}
});
