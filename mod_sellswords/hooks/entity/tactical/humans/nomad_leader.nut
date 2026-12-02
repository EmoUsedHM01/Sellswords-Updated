::Mod_Sellswords.HooksMod.hook("scripts/entity/tactical/humans/nomad_leader", function( q ) {

	q.onInit = @( __original ) function()
	{
		__original();

		local mn = this.World.Statistics.getFlags().getAsInt("ArenaRegularFightsWon");
		if (mn >= 15)
		{
			this.m.Skills.add(this.new("scripts/skills/perks/perk_nimble"));				
		}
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
				::Mod_Sellswords.add_serpent(this.actor, true);
			else if (roll <= 30.0)
				::Mod_Sellswords.add_hyena(this.actor, true);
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
				"weapons/shamshir",
				"weapons/oriental/heavy_southern_mace",
				"weapons/fighting_spear"
			];

			if (this.m.Items.getItemAtSlot(this.Const.ItemSlot.Offhand) == null)
			{
				weapons.extend([
					"weapons/oriental/two_handed_scimitar",
					"weapons/oriental/two_handed_scimitar",
					"weapons/ssu_spontoon03"						
				]);
			}

			this.m.Items.equip(this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]));
		}

		if (this.m.Items.getItemAtSlot(this.Const.ItemSlot.Offhand) == null && this.Math.rand(1, 100) <= 66)
		{
			local shields = [
				"shields/oriental/metal_round_shield"
			];
			this.m.Items.equip(this.new("scripts/items/" + shields[this.Math.rand(0, shields.len() - 1)]));
		}

		if (this.getIdealRange() == 1 && this.Math.rand(1, 100) <= 35)
		{
			local weapons = [
				"weapons/javelin"
			];

			if (this.Const.DLC.Unhold)
			{
				weapons.extend([
					"weapons/throwing_spear"
				]);
			}

			this.m.Items.addToBag(this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]));
		}
		
		local dc = this.World.getTime().Days;
		local mn = this.World.Statistics.getFlags().getAsInt("ArenaRegularFightsWon");	
		dc = this.Math.max(dc, mn * 3);			
		local roll = 0;
		if (dc >= 120)
		{
			local roll = this.Math.rand(1, 100);			
		}			
		
		if (roll <= 90)
		{
			if (dc <= 80)
			{
				this.m.Items.equip(::Legends.Items.pickHelmet([
					[3, "ssu_nomadleader_early_helmet"],
					[2, "ssu_nomadleader_proto_helmet"],						
					[1, "ssu_nomadleader_mid_helmet"],
					[0, "ssu_nomadleader_late_helmet"]					
				]));
			}
			else if (dc <= 120)
			{
				this.m.Items.equip(::Legends.Items.pickHelmet([
					[1, "ssu_nomadleader_early_helmet"],
					[1, "ssu_nomadleader_proto_helmet"],						
					[4, "ssu_nomadleader_mid_helmet"],
					[2, "ssu_nomadleader_late_helmet"]
				]));
			}				
			else if (dc > 120)
			{
				this.m.Items.equip(::Legends.Items.pickHelmet([
					[0, "ssu_nomadleader_early_helmet"],
					[1, "ssu_nomadleader_mid_helmet"],
					[3, "ssu_nomadleader_late_helmet"]
				]));
			}
			
			if (this.m.Items.getItemAtSlot(this.Const.ItemSlot.Body) == null)
			{
				this.m.Items.equip(::Legends.Items.pickArmor([
					[
						1,
						"oriental/plated_nomad_mail"
					],
					[
						1,
						"oriental/southern_long_mail_with_padding"
					],				
					[
						3,
						"oriental/plated_nomad_mail"
					],
					[
						2,
						"oriental/southern_long_mail_with_padding"
					],
					[
						1,
						"theamson_nomad_leader_armor_heavy"
					],
					[
						2,
						"citrene_nomad_leader_armor_00"
					],
					[
						1,
						"southern_knight_armor"
					]
				]));
			}
		}
		else
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "ssu_leopard_armor"],			// 225,-29				
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([				
				[1, "ssu_feathered_helmet"],	   // 210,-9 ~ 220,-10  					
			]));			
		}
	}

	// the Legends champion with the SSU named spontoon added
	q.makeMiniboss = @() function()
	{
		if (!this.actor.makeMiniboss())
		{
			return false;
		}

		this.getSprite("miniboss").setBrush("bust_miniboss");
		local r = ::Math.rand(1, 4);

		local armor = clone ::Const.Items.NamedSouthernArmors;
		local helmets = clone ::Const.Items.NamedSouthernHelmets;

		if (r == 1)
		{
			if (::Math.rand(1, 100) <= 10)
				this.m.Items.equip(::new("scripts/items/weapons/named/ssu_named_spontoon"));
			else
				this.m.Items.equip(this.new("scripts/items/" + ::Const.Items.NamedSouthernMeleeWeapons[::Math.rand(0, ::Const.Items.NamedSouthernMeleeWeapons.len() - 1)]));
		}
		else if (r == 2)
		{
			this.m.Items.equip(this.new("scripts/items/" + ::Const.Items.NamedSouthernShields[::Math.rand(0, ::Const.Items.NamedSouthernShields.len() - 1)]));
		}
		else if (r == 3)
		{
			this.m.Items.equip(::Legends.Items.pickArmor(
				::Legends.Items.convNameToList(
					armor
				)
				));
		}
		else
		{
			this.m.Items.equip(::Legends.Items.pickHelmet(
				::Legends.Items.convNameToList(
					helmets
				)
			));
		}

		::Legends.Perks.grant(this, ::Legends.Perk.Underdog);
		return true;
	}

});