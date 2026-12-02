::Mod_Sellswords.HooksMod.hook("scripts/entity/tactical/enemies/bandit_leader", function( q ) {

	q.onInit = @( __original ) function()
	{
		__original();

		if (!this.Tactical.State.isScenarioMode() && this.World.getTime().Days >= 40)
		{
			this.m.BaseProperties.MeleeSkill += 2;
			this.m.BaseProperties.Initiative += 2;

			if (this.World.getTime().Days >= 60)
			{			
				this.m.BaseProperties.MeleeDefense += 2;
				this.m.BaseProperties.RangedDefense += 2;
				this.m.BaseProperties.Bravery += 2;

				if (this.World.getTime().Days >= 80)
				{
					this.m.BaseProperties.MeleeSkill += 3;
					this.m.BaseProperties.Initiative += 3;

					if (this.World.getTime().Days >= 100)
					{
						this.m.BaseProperties.MeleeDefense += 3;
						this.m.BaseProperties.RangedDefense += 3;
						this.m.BaseProperties.Bravery += 3;
					}
				}
			}
		}

		if (("Assets" in this.World) && this.World.Assets != null && this.World.Assets.getEconomicDifficulty() == this.Const.Difficulty.Legendary)
		{
			local dc = this.World.getTime().Days;
			local dca = this.Math.floor(dc/50) + this.Math.floor(dc/100) + this.Math.floor(dc/150) + this.Math.floor(dc/200);
			dca = this.Math.min(dca, 8 + this.Math.floor(dc/100));
			this.m.BaseProperties.MeleeSkill += dca;
			this.m.BaseProperties.MeleeDefense += 0.5 * dca;
			this.m.BaseProperties.RangedSkill += dca;
			this.m.BaseProperties.RangedDefense += 0.5 * dca;
			this.m.BaseProperties.Bravery += dca;
			this.m.BaseProperties.Hitpoints += 2 * dca;
		}

		if (::Mod_Sellswords.EnableHostileSequences)
		{
			local roll = this.Math.rand(1.0, 100.0);
			if (roll <= 15.0)
			{
				if (roll <= 3.0)
					::Mod_Sellswords.add_ghoul(this.actor, true);
				else if (roll <= 6.0)
					::Mod_Sellswords.add_ghoul(this.actor, false);
				else if (roll <= 9.0)
					::Mod_Sellswords.add_orc(this.actor, true);
				else if (roll <= 12.0)
					::Mod_Sellswords.add_orc(this.actor, false);
				else
					::Mod_Sellswords.add_unhold(this.actor, false);
			}
		}
	}

	q.onDeath = @(__original) function(_killer, _skill, _tile, _fatalityType)
	{
		__original(_killer, _skill, _tile, _fatalityType);
		if (::Mod_Sellswords.EnableHostileSequences)
			::Mod_Sellswords.doHostileSequencePotionDrop(_killer, _skill, _tile, _fatalityType, this.actor);
	}

	q.assignRandomEquipment = @( __original ) function()
	{
		__original();
		if (this.m.Items.getItemAtSlot(this.Const.ItemSlot.Mainhand) == null)
		{
			local weapons = [
				"weapons/noble_sword",
				"weapons/fighting_axe",
				"weapons/warhammer",
				"weapons/legend_battle_glaive",
				"weapons/fighting_spear",
				"weapons/winged_mace",
				"weapons/arming_sword",
				"weapons/military_cleaver"
			];

			if (this.m.Items.getItemAtSlot(this.Const.ItemSlot.Offhand) == null)
			{
				weapons.extend([
					"weapons/greatsword",
					"weapons/ssu_kriegsmesser",
					"weapons/greataxe",
					"weapons/legend_swordstaff",
					"weapons/warbrand",
					"weapons/ssu_spontoon03",
				]);
			}

			this.m.Items.equip(this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]));
		}

		if (this.m.Items.getItemAtSlot(this.Const.ItemSlot.Offhand) == null)
		{
			local shields = [
				"shields/heater_shield",
				"shields/heater_shield",
				"shields/kite_shield"
			];
			this.m.Items.equip(this.new("scripts/items/" + shields[this.Math.rand(0, shields.len() - 1)]));
		}

		if (this.Math.rand(1, 100) <= 35)
		{
			local weapons = [
				"weapons/throwing_axe",
				"weapons/javelin"
			];
			this.m.Items.addToBag(this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]));
		}

		local dc = this.World.getTime().Days;
		local mn = this.World.Statistics.getFlags().getAsInt("ArenaRegularFightsWon");	
		dc = this.Math.max(dc, mn * 3);			
		if (dc <= 35)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[3, "ssu_bandit_early"],		 //180 				
				[1, "ssu_bandit_mid"],	  	   //220					
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([
				[1, "ssu_bandit_helmet_low"],			//125,-6				 					
				[1, "ssu_bandit_helmet_early"],		  //170,-10					
			]));
		}
		else if (dc <= 60)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "ssu_bandit_early"],		 //180 				
				[1, "ssu_bandit_mid"],	  	   //220					
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([
				[1, "ssu_bandit_helmet_low"],			//125,-6				 					
				[3, "ssu_bandit_helmet_early"],		  //170,-10
				[1, "red_bandit_leader_helmet"],	   //195					
				[1, "ssu_bandit_helmet_mid"],			//215,-12				
			]));
		}
		else if (dc <= 85)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "ssu_bandit_early"],		 //180 				
				[2, "ssu_bandit_mid"],	  	   //220
				[1, "ssu_bandit_late"],		  //270 									
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([				 					
				[2, "ssu_bandit_helmet_early"],		  //170,-10
				[2, "red_bandit_leader_helmet"],	   //195					
				[4, "ssu_bandit_helmet_mid"],			//215,-12					
				[1, "ssu_hedgeknight_low"],			//255,-16					
			]));
		}
		else if (dc <= 120)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "ssu_bandit_late"],		  //270 				
				[1, "ssu_bandit_heavy"],	 	   //290					
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([	
				[1, "red_bandit_leader_helmet"],	   //195				
				[1, "ssu_bandit_helmet_mid"],			//215,-12
				[3, "ssu_enclave_kettle_with_chain"],   //265,-17					
				[1, "ssu_enclave_kettle"],			  //270,-18					
				[1, "ssu_hedgeknight_low"],			//255,-16					
			]));
		}
		else if (dc <= 160)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "ssu_bandit_late"],		  //270 				
				[2, "ssu_bandit_heavy"],	 	   //290					
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([					
				[1, "ssu_enclave_kettle_with_chain"],   //265,-17					
				[1, "ssu_enclave_kettle"],			  //270,-18					
				[1, "ssu_hedgeknight_low"],			//255,-16					
			]));
		}
		else if (dc > 160)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "ssu_bandit_late"],		  //270 				
				[3, "ssu_bandit_heavy"],	 	   //290					
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([					
				[1, "ssu_enclave_kettle_with_chain"],   //265,-17					
				[2, "ssu_enclave_kettle"],			  //270,-18					
				[1, "ssu_hedgeknight_low"],			//255,-16					
			]));
		}			
	}

	// the Legends champion with the SSU named spontoon added
	q.makeMiniboss = @() function()
	{
		if (!this.actor.makeMiniboss()) {
			return false;
		}

		this.getSprite("miniboss").setBrush("bust_miniboss");
		local shields = clone ::Const.Items.NamedShields;
		shields.extend([
			"shields/named/named_bandit_kite_shield",
			"shields/named/named_bandit_heater_shield"
		]);
		local r = ::Math.rand(1, 100);

		if (r < 30) {
			local incompatibleWeapons = ["weapons/named/named_battle_whip", "weapons/named/named_dagger", "weapons/named/named_estoc"];
			local namedWeaponArray = clone ::Const.Items.NamedMeleeWeapons.filter(@(_, _weapon) (incompatibleWeapons.find(_weapon) == null));  // Temporary solution to prevent these minibosses from spawning with bad or incompatible weapons
			if (::Math.rand(1, 100) <= 10)
				this.getItems().equip(::new("scripts/items/weapons/named/ssu_named_spontoon"));
			else
				this.getItems().equip(::Legends.Items.pickItem(namedWeaponArray.map(@(_it)[1, _it]), "scripts/items/"));
		} else if (r < 60) {
			local named = ::Const.Items.NamedArmors;
			local weightName = ::Legends.Items.convNameToList(named);
			this.m.Items.equip(::Legends.Items.pickArmor(weightName));
		} else if (r < 90) {
			local named = ::Const.Items.NamedHelmets;
			local weightName = ::Legends.Items.convNameToList(named);
			this.m.Items.equip(::Legends.Items.pickHelmet(weightName));
		} else {
			this.m.Items.equip(this.new("scripts/items/" + shields[::Math.rand(0, shields.len() - 1)]));
		}

		::Legends.Perks.grant(this, ::Legends.Perk.Underdog);
		return true;
	}

});