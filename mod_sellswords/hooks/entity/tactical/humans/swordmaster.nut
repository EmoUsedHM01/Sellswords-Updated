::Mod_Sellswords.HooksMod.hook("scripts/entity/tactical/humans/swordmaster", function( q ) {

	q.onInit = @( __original ) function()
	{
		__original();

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

		this.m.Skills.add(this.new("scripts/skills/perks/perk_overwhelm"));

		local dc = this.World.getTime().Days;
		local mn = this.World.Statistics.getFlags().getAsInt("ArenaRegularFightsWon");
		dc = this.Math.max(dc, 3 * mn);
		local blk = this.Math.rand(1, 100);

		if (dc > 180 && blk >= 80)
			this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_blockmaster"));
		else if(dc > 140 && blk >= 60)
			this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_blockskilled"));
		else if(dc > 100 && blk >= 40)
			this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_blocknormal"));

		if (!this.Tactical.State.isScenarioMode() && this.World.getTime().Days >= 75)
		{
			this.m.Skills.add(this.new("scripts/skills/perks/perk_legend_flux"));	
			this.m.BaseProperties.Initiative += 3;

			if (this.World.getTime().Days >= 100)
			{
				this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_fob"));
				this.m.Skills.add(this.new("scripts/skills/perks/perk_legend_perfect_fit"));

				if (this.World.getTime().Days >= 125)
				{
					this.m.Skills.add(this.new("scripts/skills/perks/perk_legend_lithe"));
					this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_signaturemove"));
					this.m.BaseProperties.MeleeSkill += 2;
					this.m.BaseProperties.MeleeDefense += 2;
					this.m.BaseProperties.RangedDefense += 2;
					this.m.BaseProperties.Initiative += 2;

					if (this.World.getTime().Days >= 150)
					{
						this.m.Skills.add(this.new("scripts/skills/perks/perk_legend_balance"));
						this.m.BaseProperties.DamageDirectMult = 1.25;
						this.m.BaseProperties.MeleeSkill += 3;
						this.m.BaseProperties.Initiative += 5;

						if (this.World.getTime().Days >= 175)
						{
							this.m.Skills.add(this.new("scripts/skills/perks/perk_legend_in_the_zone"));
							this.m.BaseProperties.MeleeDefense += 3;
							this.m.BaseProperties.Initiative += 5;
							this.m.BaseProperties.RangedDefense += 3;
						}
					}
				}
			}
		}

		if (::Mod_Sellswords.EnableHostileSequences)
		{
			local roll = this.Math.rand(1.0, 100.0);
			if (roll <= 10.0)
				::Mod_Sellswords.add_serpent(this.actor, true);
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
		
		if (this.m.Items.hasEmptySlot(this.Const.ItemSlot.Mainhand))
		{
			local weapons = [
				"weapons/noble_sword",
				"weapons/noble_sword",					
				"weapons/estoc"
			];

			if (this.Const.DLC.Wildmen || this.Const.DLC.Desert)
			{
				weapons.extend([
					"weapons/shamshir"
				]);
			}

			this.m.Items.equip(this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]));
		}

		local r = this.Math.rand(1, 3);
		local dc = this.World.getTime().Days;
		local mn = this.World.Statistics.getFlags().getAsInt("ArenaRegularFightsWon");	
		dc = this.Math.max(dc, mn * 3);			
		if (r <= 2)
		{
			if (dc <= 80)
			{
				this.m.Items.equip(::Legends.Items.pickArmor([
					[3, "ssu_swordmaster_early_armor"],
					[1, "ssu_swordmaster_mid_armor"],
					[0, "ssu_swordmaster_late_light_armor"],
					[0, "ssu_swordmaster_late_medium_armor"]						
				]));
				this.m.Items.equip(::Legends.Items.pickHelmet([
					[3, "ssu_swordmaster_early_helmet"],
					[1, "ssu_swordmaster_mid_light_helmet"],
					[0, "ssu_swordmaster_late_medium_helmet"]						
				]));
			}
			else if (dc <= 115)
			{
				this.m.Items.equip(::Legends.Items.pickArmor([
					[1, "ssu_swordmaster_early_armor"],
					[2, "ssu_swordmaster_mid_armor"],
					[0, "ssu_swordmaster_late_light_armor"],
					[0, "ssu_swordmaster_late_medium_armor"]
				]));
				this.m.Items.equip(::Legends.Items.pickHelmet([
					[1, "ssu_swordmaster_early_helmet"],
					[2, "ssu_swordmaster_mid_light_helmet"],
					[0, "ssu_swordmaster_late_medium_helmet"]	
				]));
			}
			else if (dc <= 150)
			{
				this.m.Items.equip(::Legends.Items.pickArmor([
					[0, "ssu_swordmaster_early_armor"],
					[2, "ssu_swordmaster_mid_armor"],
					[1, "ssu_swordmaster_late_light_armor"],
					[1, "ssu_swordmaster_late_medium_armor"]
				]));
				this.m.Items.equip(::Legends.Items.pickHelmet([
					[2, "ssu_swordmaster_early_helmet"],
					[3, "ssu_swordmaster_mid_light_helmet"],
					[1, "ssu_swordmaster_late_medium_helmet"],
					[1, "ssu_feathered_helmet"],			   	// 210,-9 ~ 220,-10							
				]));
			}				
			else if (dc > 150)
			{
				this.m.Items.equip(::Legends.Items.pickArmor([
					[0, "ssu_swordmaster_early_armor"],
					[0, "ssu_swordmaster_mid_armor"],
					[1, "ssu_swordmaster_late_light_armor"],
					[1, "ssu_swordmaster_late_medium_armor"]
				]));
				this.m.Items.equip(::Legends.Items.pickHelmet([
					[0, "ssu_swordmaster_early_helmet"],
					[0, "ssu_swordmaster_mid_light_helmet"],
					[1, "ssu_swordmaster_late_medium_helmet"],
					[1, "ssu_feathered_helmet"],			   	// 210,-9 ~ 220,-10						
				]));
			}			
		}
		else if (r == 3)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[
					1,
					"footman_armor"
				],
				[
					1,
					"leather_scale_armor"
				],
				[
					1,
					"light_scale_armor"
				]
			]));
			if (this.Math.rand(1, 100) <= 90)
			{
				this.m.Items.equip(::Legends.Items.pickHelmet([
					[
						3,
						"nasal_helmet"
					],
					[
						2,
						"nasal_helmet_with_mail"
					],
					[
						2,
						"mail_coif"
					],
					[
						1,
						"feathered_hat"
					],
					[
						1,
						"headscarf"
					]
				]));
			}
		}
	}

	// the Legends champion with the SSU named armor added
	q.makeMiniboss = @() function()
	{
		if (!this.actor.makeMiniboss()) {
			return false;
		}

		this.getSprite("miniboss").setBrush("bust_miniboss");
		local weapons = [
			"weapons/named/named_sword",
			"weapons/named/named_estoc",
			"weapons/named/named_sword",
			"weapons/named/named_shamshir",
			"weapons/named/named_fencing_sword"
		];

		local armor = [
			"armor/named/black_leather_armor",
			"armor/named/blue_studded_mail_armor",
			"armor/named/named_noble_mail_armor"
		];

		if (::Math.rand(1, 100) <= 70) {
			local weapon = weapons[::Math.rand(0, weapons.len() - 1)];
			this.m.Items.equip(this.new("scripts/items/" + weapon));
			if (!this.m.Items.hasBlockedSlot(::Const.ItemSlot.Offhand) && ::Math.rand(1, 100) <= 50) {
				this.m.Items.equip(this.new("scripts/items/" + weapon));
				::Legends.Perks.grant(this, ::Legends.Perk.LegendAmbidextrous);
				this.m.Items.updateDualWield();
			}
		} else {
			local armors = ::Legends.Items.convNameToList(armor);
			armors.push([1, "ssu_named_noble_mail_armor"]);
			this.m.Items.equip(::Legends.Items.pickArmor(armors));
		}

		this.m.BaseProperties.DamageDirectMult *= 1.25;
		::Legends.Perks.grant(this, ::Legends.Perk.Relentless);
		return true;
	}

});