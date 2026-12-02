::Mod_Sellswords.HooksMod.hook("scripts/states/tactical_state", function( q ) {

	// the corpses for the SSU summoning skills, on top of the Legends loot
	q.gatherLoot = @(__original) function()
	{
		__original();

		if (this.isScenarioMode())
			return;

		local isArena = this.m.StrategicProperties != null && this.m.StrategicProperties.IsArenaMode;

		if (!isArena && this.m.StrategicProperties != null && this.m.StrategicProperties.IsLootingProhibited)
			return;

		local chance = 10;
		local zombieDogLoot = false;
		local zombieLoot = false;
		local skeletonLoot = false;

		foreach( bro in this.World.getPlayerRoster().getAll() )
		{
			if (!bro.isAlive())
				continue;

			if (::Legends.Backgrounds.hasAny(bro, ::Legends.Background.Gravedigger, ::Legends.Background.Graverobber))
				chance += 5;

			if (::Legends.Perks.has(bro, ::Legends.Perk.LegendReclamation))
				chance += ::Legends.Perks.get(bro, ::Legends.Perk.LegendReclamation).m.LootChance;

			if (bro.getSkills().hasSkill("perk.ssu_necro_summon_zombie_dog"))
				zombieDogLoot = true;

			if (bro.getSkills().hasSkill("perk.ssu_necro_summon_zombie"))
				zombieLoot = true;

			if (bro.getSkills().hasSkill("perk.ssu_necro_summon_skeleton"))
				skeletonLoot = true;
		}

		if (!zombieDogLoot && !zombieLoot && !skeletonLoot)
			return;

		local dogs = ["A Wolf", "A Direwolf", "Wardog", "Warhound"];
		local loot = [];
		local size = this.Tactical.getMapSize();

		for( local x = 0; x < size.X; ++x )
		{
			for( local y = 0; y < size.Y; ++y )
			{
				local tile = this.Tactical.getTileSquare(x, y);

				if (!tile.Properties.has("Corpse"))
					continue;

				local corpse = tile.Properties.get("Corpse");

				if (zombieDogLoot && dogs.find(corpse.CorpseName) != null && this.Math.rand(1, 100) <= chance)
					loot.push(this.new("scripts/items/spawns/ssu_necro_zombie_dog"));

				if (corpse.isHuman != 1 && corpse.isHuman != 2)
					continue;

				if (zombieLoot && this.Math.rand(1, 100) <= chance)
					loot.push(this.new("scripts/items/spawns/legend_zombie_item"));

				if (skeletonLoot && this.Math.rand(1, 100) <= chance)
					loot.push(this.new("scripts/items/spawns/legend_skeleton_item"));
			}
		}

		if (loot.len() == 0)
			return;

		loot.extend(this.m.CombatResultLoot.getItems());
		this.m.CombatResultLoot.assign(loot);
		this.m.CombatResultLoot.sort();
	}

});
