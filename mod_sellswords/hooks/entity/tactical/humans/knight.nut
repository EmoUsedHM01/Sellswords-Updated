::Mod_Sellswords.HooksMod.hook("scripts/entity/tactical/humans/knight", function( q ) {

	q.onInit = @( __original ) function()
	{
		__original();

		this.m.Skills.add(this.new("scripts/skills/perks/perk_hold_out"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_armor_mastery_heavy"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_signaturemove"));

		local dc = this.World.getTime().Days;
		local blk = this.Math.rand(1, 100);

		if (dc > 210 && blk >= 85)
			this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_blockmaster"));
		else if(dc > 175 && blk >= 70)
			this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_blockskilled"));
		else if(dc > 140 && blk >= 55)
			this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_blocknormal"));

		if (!(this.Tactical.State != null && this.Tactical.State.isScenarioMode()) && this.World.getTime().Days >= 80)
		{
			this.m.Skills.add(this.new("scripts/skills/perks/perk_legend_true_believer"));
			this.m.BaseProperties.Stamina += 5;

			if (this.World.getTime().Days >= 120)
			{
				this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_fob"));	
				this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_honorheritage"));
				this.m.BaseProperties.Stamina += 5;	

				if (this.World.getTime().Days >= 150)
				{

					this.m.BaseProperties.MeleeSkill += 2;
					this.m.BaseProperties.MeleeDefense += 2;
					this.m.BaseProperties.RangedDefense += 2;

					if (this.World.getTime().Days >= 180)
					{
						this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_totalcover"));
						this.m.Skills.add(this.new("scripts/skills/perks/perk_legend_last_stand"));
						this.m.BaseProperties.MeleeSkill += 3;
						this.m.BaseProperties.Stamina += 5;

						if (this.World.getTime().Days >= 210)
						{

							this.m.BaseProperties.MeleeDefense += 3;
							this.m.BaseProperties.RangedDefense += 3;
						}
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
			if (roll <= 10.0)
				::Mod_Sellswords.add_necrosavant(this.actor, true);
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
		
		local r;
		local banner = 4;
		local dc = this.World.getTime().Days;			
		local mn = this.World.Statistics.getFlags().getAsInt("ArenaRegularFightsWon");	
		dc = this.Math.max(dc, mn * 3);
		if (("State" in this.Tactical) && this.Tactical.State != null && !this.Tactical.State.isScenarioMode())
		{
			banner = this.World.FactionManager.getFaction(this.getFaction()).getBanner();
		}
		else
		{
			banner = this.getFaction();
		}			

		this.m.Surcoat = banner;

		this.getSprite("surcoat").setBrush("surcoat_" + (banner < 10 ? "0" + banner : banner));

		if (this.m.Items.hasEmptySlot(this.Const.ItemSlot.Mainhand))
		{
			local weapons = [
				"weapons/fighting_axe",
				"weapons/noble_sword",
				"weapons/winged_mace",
				"weapons/warhammer"
			];
			this.m.Items.equip(this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]));
		}

		if (this.m.Items.hasEmptySlot(this.Const.ItemSlot.Offhand))
		{
			r = this.Math.rand(1, 2);
			local shield;
			local rr = this.Math.rand(1, 200);
			if (rr > dc)
			{
				if (r == 1)
				{
					shield = this.new("scripts/items/shields/faction_heater_shield");
				}
				else if (r == 2)
				{
					shield = this.new("scripts/items/shields/faction_kite_shield");
				}
			}
			else if (rr <= dc)
			{
				shield = this.new("scripts/items/shields/legend_faction_tower_shield");				
			}

			shield.setFaction(banner);
			this.m.Items.equip(shield);
		}
		
		if (dc <= 80)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[2, "ssu_plate_scale_early"],		 //280,-35						   280
				[1, "ssu_plate_scale_early_patched"],	  //275,-36
				[1, "ssu_plate_full_early"],			//300,-40
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([
				[2, "ssu_knight_helmet_early_unadorned"],			//255 -16	310,-21		300,6/8
				[2, "faction_helm",banner],					 //265,-16					
				[1, "ssu_knight_helmet_early_decorative"],			//310,-20   280,-17	
				[2, "ssu_faction_knight_helm_great_helm_heavy",banner],		  			//305,-20  	
				[1, "ssu_faction_knight_helm_great_helm_armet",banner],		   		//305,-19  					
			]));
		}
		else if (dc <= 105)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[2, "ssu_plate_scale_early"],		 //280,-35						 300
				[1, "ssu_plate_scale_early_patched"],	  //275,-36
				[3, "ssu_plate_full_early"],			//300,-40
				[1, "ssu_plate_scale_mid"],	  //315,-40
				[1, "ssu_plate_full_mid"],		   //320,-41					
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([
				[1, "ssu_knight_helmet_early_unadorned"],			//255 -16	310,-21		   330,9/15 
				[3, "faction_helm",banner],					 //265,-16					
				[1, "ssu_knight_helmet_early_decorative"],			//310,-20   280,-17
				[1, "ssu_knight_helmet_mid_bread"],			//350,-23 
				[1, "ssu_knight_helmet_mid_decorative"],		 //335,-22
				[1, "ssu_knight_helmet_mid_unadorned"],			//325 -21
				[1, "ssu_faction_knight_helm_enclave_armet",banner],  //355,-24
				[1, "ssu_enclave_armet"],			   //355,-24  					
				[2, "ssu_faction_knight_helm_great_helm_faceplate_01",banner],			//340,-24 
				[1, "ssu_faction_knight_helm_great_helm_armet_heavy",banner],	 		//345,-23 
				[2, "ssu_faction_knight_helm_great_helm_frogmouth",banner],	   		//340,-22 					
			]));
		}
		else if (dc <= 130)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "ssu_plate_scale_mid"],	  //315,-40							 320
				[1, "ssu_plate_full_mid"],		   //320,-41
				[1, "ssu_plate_full_mid_reinforced"],	 //335,-43					
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([				
				[2, "ssu_knight_helmet_mid_bread"],			//350,-23						350,10/16
				[2, "ssu_knight_helmet_mid_decorative"],		 //335,-22
				[1, "ssu_knight_helmet_mid_unadorned"],			//325 -21
				[4, "ssu_faction_knight_helm_enclave_armet",banner],  //355,-24 
				[1, "ssu_enclave_armet"],			   //355,-24  	
				[1, "ssu_faction_knight_helm_great_helm_faceplate_01",banner],			//340,-24 
				[3, "ssu_faction_knight_helm_great_helm_armet_heavy",banner],	 		//345,-23 
				[2, "ssu_faction_knight_helm_great_helm_frogmouth",banner],	   		//340,-22 					 					
			]));
		}	
		else if (dc <= 160)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "ssu_plate_full_mid"],		   //320,-41					340
				[2, "ssu_plate_full_mid_reinforced"],	 //335,-43
				[1, "ssu_plate_full_late"],	   //370,-50					
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([				
				[1, "ssu_knight_helmet_mid_bread"],			//350,-23			   370,8/12				 				
				[2, "ssu_faction_knight_helm_enclave_armet",banner],  //355,-24 
				[1, "ssu_enclave_armet"],			   //355,-24  	
				[2, "ssu_knight_helmet_mid_bascinet_faceplate"],			   //385,-26
				[2, "ssu_faction_knight_helm_great_helm_faceplate_02",banner],			//365,-23					
				[2, "ssu_faction_knight_helm_great_helm_frogmouth_heavy",banner],  		//380,-26 
				[2, "ssu_faction_knight_helm_great_helm_faceplate_heavy_01",banner],	  //385,-30 					
			]));
		}	
		else if (dc <= 185)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "ssu_plate_full_late"],	   //370,-50				 375
				[1, "ssu_plate_full_heavy"],	   //380,-49					
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([	   					 	
				[3, "ssu_faction_knight_helm_enclave_great_bascinet",banner],  //415,-29		  410,6/10
				[1, "ssu_enclave_great_bascinet"],			   //415,-29	
				[1, "ssu_enclave_armet_late"],			   //400,-28
				[1, "ssu_knight_helmet_late_mixed"],				//410, min 400	
				[1, "ssu_knight_helmet_late_mixed_patched"],		//405, min 390 
				[3, "ssu_faction_knight_helm_great_helm_faceplate_heavy_02",banner],	  //410,-32 					
			]));
		}	
		else if (dc <= 210)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "ssu_plate_full_late"],	   //370,-50			 
				[2, "ssu_plate_full_heavy"],	   //380,-49		  380
				[1, "ssu_plate_full_knight"]		 //430,-56						
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([					
				[2, "ssu_enclave_great_bascinet_late"],			   //465,-32			 		  440,9/18
				[5, "ssu_faction_knight_helm_enclave_venitian_bascinet",banner],   //460,-33
				[3, "ssu_enclave_venitian_bascinet"],			   //460,-33	
				[1, "ssu_faction_knight_helm_enclave_great_bascinet",banner],  //415,-29	   
				[1, "ssu_enclave_great_bascinet"],			   //415,-29	
				[1, "ssu_knight_helmet_late_mixed"],				//410, min 400	
				[1, "ssu_knight_helmet_late_mixed_patched"],		//405, min 390					
				[1, "ssu_knight_helmet_late_enclave_ichi"],			   //420
				[3, "ssu_faction_knight_helm_frogmouth_faceplate",banner],  //440,-30					
			]));
		}
		else if (dc <= 235)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "ssu_plate_full_heavy_late"],	   //435,-57		 410
				[1, "ssu_plate_full_heavy"],	   //380,-49
				[1, "ssu_plate_full_knight"]		 //430,-56						
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([												
				[4, "ssu_faction_knight_helm_enclave_great_helm",banner],	//475,-36	   480,4/8
				[1, "ssu_enclave_great_helm"],				//475,-36						
				[1, "ssu_enclave_great_bascinet_late"],			  //465,-32
				[1, "ssu_knight_helmet_late_enclave_ni"],			   //460
				[1, "ssu_knight_helmet_late_enclave_sann"]			   //460					
			]));
		}
		else if (dc > 235)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[2, "ssu_plate_full_knight_late"],		//465,-58		  450
				[1, "ssu_plate_full_knight"]		 //430,-56						
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([						
				[1, "ssu_enclave_venitian_bascinet_late"],			   //490,-31				   500,4/8			
				[4, "ssu_faction_knight_helm_enclave_great_helm_late",banner],	//515
				[1, "ssu_enclave_great_helm"],				//475,-36	
				[2, "ssu_enclave_great_helm_late"],			   //515
				[1, "ssu_lion_helmet"],			   //515					
			]));
		}			
	}
	// the Legends champion with the SSU named armor and helmet added
	q.makeMiniboss = @() function()
	{
		if (!this.actor.makeMiniboss()) {
			return false;
		}

		local banner = 9;

		if (("State" in ::Tactical) && ::Tactical.State != null && !::Tactical.State.isScenarioMode()) {
			banner = ::World.FactionManager.getFaction(this.getFaction()).getBanner();
		} else {
			banner = this.getFaction();
		}

		if (::Tactical.State.isScenarioMode()) {
			banner = 9;
		}

		this.getSprite("miniboss").setBrush("bust_miniboss");
		local weapons = [
			"weapons/named/named_axe",
			"weapons/named/legend_named_zweihander",
			"weapons/named/legend_named_flamberge",
			"weapons/named/named_mace",
			"weapons/named/named_sword",
			"weapons/named/legend_named_longsword",
			"weapons/named/named_poleaxe"
		];
		local shields = clone ::Const.Items.NamedShields;
		local armor = [
			"armor/named/brown_coat_of_plates_armor",
			"armor/named/golden_scale_armor",
			"armor/named/green_coat_of_plates_armor",
			"armor/named/heraldic_mail_armor"
		];

		local r = ::Math.rand(1, 3);

		if (r == 1) {
			this.m.Items.equip(this.new("scripts/items/" + weapons[::Math.rand(0, weapons.len() - 1)]));
		} else if (r == 2) {
			this.m.Items.equip(this.new("scripts/items/" + shields[::Math.rand(0, shields.len() - 1)]));
		} else {
			local armors = ::Legends.Items.convNameToList(armor);
			armors.extend([
				[1, "ssu_named_full_armor_cloth"],
				[1, "ssu_named_full_armor_chain"],
				[1, "ssu_named_full_armor_plate"]
			]);
			local h = ::Legends.Items.pickArmor(armors);

			if (::Math.rand(1, 100) <= 75 && ::Const.DLC.Unhold) {
				local upgrades = [
					"armor_upgrades/legend_armor_pauldrons_shoulderplates_heraldic",
					"armor_upgrades/legend_joint_cover_upgrade",
					"armor_upgrades/legend_mail_patch_upgrade"
				];
				local r = ::Math.rand(0, upgrades.len() - 1);
				local pauldrons = ::new("scripts/items/legend_armor/" + upgrades[r]);

				if (r == 0) {
					local bannerVariants = {
						[3] = 4,
						[4] = 3,
						[6] = 1,
						[7] = 5,
						[9] = 3,
						[10] = 5
					};
					if (banner in bannerVariants) {
						pauldrons.setVariant(bannerVariants[banner]);
						pauldrons.updateVariant();
					}
					h.setUpgrade(pauldrons);
				}
			}

			this.m.Items.equip(h);
		}
		this.m.Items.equip(::Legends.Items.pickHelmet([
			[3, ::Legends.Helmet.Named.legend_frogmouth_helm_crested_painted],
			[3, ::Legends.Helmet.Named.bascinet_named],
			[3, ::Legends.Helmet.Named.kettle_helm_named],
			[3, ::Legends.Helmet.Named.deep_cervelliere_named],
			[3, ::Legends.Helmet.Named.barbute_named],
			[3, ::Legends.Helmet.Named.italo_norman_helm_named],
			[1, ::Legends.Helmet.Named.legend_helm_full_named],
			[3, "ssu_named_full_helmet"]
		]));

		::Legends.Perks.grant(this, ::Legends.Perk.KillingFrenzy);
		::Legends.Perks.grant(this, ::Legends.Perk.HoldOut);
		return true;
	}

});