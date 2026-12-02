::Mod_Sellswords.HooksMod.hook("scripts/entity/tactical/humans/barbarian_champion", function ( q ) {

	q.onInit = @( __original ) function()
	{
		__original();
		this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_bruiser"));

		if (!this.Tactical.State.isScenarioMode() && this.World.getTime().Days >= 80)
		{
			this.m.BaseProperties.Armor[this.Const.BodyPart.Head] += 10;
			this.m.BaseProperties.ArmorMax[this.Const.BodyPart.Head] += 10;
			this.m.BaseProperties.Armor[this.Const.BodyPart.Body] += 10;
			this.m.BaseProperties.ArmorMax[this.Const.BodyPart.Body] += 10;

			if (this.World.getTime().Days >= 160)
			{
				this.m.BaseProperties.Armor[this.Const.BodyPart.Head] += 10;
				this.m.BaseProperties.ArmorMax[this.Const.BodyPart.Head] += 10;
				this.m.BaseProperties.Armor[this.Const.BodyPart.Body] += 10;
				this.m.BaseProperties.ArmorMax[this.Const.BodyPart.Body] += 10;
				this.m.Skills.add(this.new("scripts/skills/perks/perk_legend_last_stand"));

				if (this.World.getTime().Days >= 200)
				{
					this.m.BaseProperties.Armor[this.Const.BodyPart.Head] += 10;
					this.m.BaseProperties.ArmorMax[this.Const.BodyPart.Head] += 10;
					this.m.BaseProperties.Armor[this.Const.BodyPart.Body] += 10;
					this.m.BaseProperties.ArmorMax[this.Const.BodyPart.Body] += 10;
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
			if (roll <= 20.0)
				::Mod_Sellswords.add_unhold(this.actor, false);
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
				"weapons/barbarians/ssu_barbarian_hammer",
				"weapons/barbarians/ssu_barbarian_mace",	
				"weapons/barbarians/crude_axe",
				"weapons/barbarians/blunt_cleaver",
				"weapons/barbarians/rusty_warblade",
				"weapons/barbarians/heavy_rusty_axe"
			];
			::Mod_Sellswords.HookHelper.equipWeapon(this, weapons[this.Math.rand(0, weapons.len() - 1)]);
		}

		if (this.getIdealRange() == 1 && this.Math.rand(1, 100) <= 50)
		{
			local weapons = [
				"weapons/throwing_axe",
				"weapons/javelin"
			];

			if (this.Const.DLC.Unhold)
				weapons.push("weapons/throwing_spear");

			this.m.Items.addToBag(this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]));
		}

		local armor = [
			[
				33,
				"ssu_barbarian_rugged_scale_armor"
			],
			[
				34,
				"ssu_barbarian_heavy_iron_armor"
			],
			[
				33,
				"ssu_barbarian_thick_plated_barbarian_armor"
			]
		];

		armor.push([
			5,
			"ssu_barbarian_reinforced_heavy_iron_armor"
		]);

		this.m.Items.equip(::Legends.Items.pickArmor(armor));

		if (this.m.Items.hasEmptySlot(this.Const.ItemSlot.Head))
		{
			this.m.Items.equip(::Legends.Items.pickHelmet([
				[
					1,
					"barbarians/crude_faceguard_helmet"
				],
				[
					1,
					"barbarians/closed_scrap_metal_helmet"
				],
				[
					1,
					"barbarians/crude_metal_helmet"
				]
			]));
		}
	}

	// the Legends champion with the SSU armor and helmets added
	q.makeMiniboss = @() function()
	{
		if (!this.actor.makeMiniboss())
		{
			return false;
		}

		this.getSprite("miniboss").setBrush("bust_miniboss");
		local weapons = ::Const.Items.NamedBarbarianWeapons;
		local armor = ::Const.Items.NamedBarbarianArmors;
		local helmets = ::Const.Items.NamedBarbarianHelmets;
		::Legends.Perks.grant(this, ::Legends.Perk.Fearsome);
		local r = ::Math.rand(1, 4);
		if (::Math.rand(1, 100) <= 5) {
			weapons = ::Const.Items.NamedBarbarianWeaponsHigh;
			this.m.Items.equip(this.new("scripts/items/" + weapons[::Math.rand(0, weapons.len() - 1)]));
			return true;
		}
		if (r == 1) {
			this.m.Items.equip(this.new("scripts/items/" + weapons[::Math.rand(0, weapons.len() - 1)]));
		}
		else if (r == 2) {
			local weightName = ::Legends.Items.convNameToList(armor);
			weightName.extend([[1, "ssu_barbarian_champion_fur"], [1, "ssu_barbarian_champion_skull"]]);
			this.m.Items.equip(::Legends.Items.pickArmor(weightName));
		}
		else if (r == 3) {
			local weapons = [
				"weapons/named/legend_named_heavy_throwing_axe",
				"weapons/named/legend_named_heavy_javelin"
			];
			this.m.Items.addToBag(this.new("scripts/items/" + weapons[::Math.rand(0, weapons.len() - 1)]));
		}
		else {
			local weightName = ::Legends.Items.convNameToList(helmets);
			weightName.extend([[1, "ssu_barbarian_champion_skull"], [1, "ssu_barbarian_champion_spiked"]]);
			this.m.Items.equip(::Legends.Items.pickHelmet(weightName));
		}

		return true;
	}

});
