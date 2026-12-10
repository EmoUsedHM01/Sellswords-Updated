this.ssu_rifleman <- this.inherit("scripts/entity/tactical/human", {
	m = {},
	function create()
	{
		this.m.Type = this.Const.EntityType.SsuArquebusier;
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.Const.Tactical.Actor.SsuArquebusier.XP;
		this.human.create();
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.CommonMale;
		this.m.HairColors = this.Const.HairColors.Young;
		this.m.Beards = this.Const.Beards.Tidy;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/military_gunner_agent");
		this.m.AIAgent.setActor(this);
	}

	function onInit()
	{
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.SsuArquebusier);
		b.TargetAttractionMult = 1.1;

		if (("Assets" in this.World) && this.World.Assets != null && this.World.Assets.getEconomicDifficulty() == this.Const.Difficulty.Legendary)
		{
			local dc = this.World.getTime().Days;
			local dca = this.Math.floor(dc/50) + this.Math.floor(dc/100) + this.Math.floor(dc/150) + this.Math.floor(dc/200);
			dca = this.Math.min(dca, 8 + this.Math.floor(dc/100));
			b.MeleeSkill += dca;
			b.MeleeDefense += 0.5 * dca;
			b.RangedSkill += dca;
			b.RangedDefense += 0.5 * dca;
			b.Bravery += dca;
			b.Hitpoints += 2 * dca;
		}

		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_military");
		this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_take_aim"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_mastery_firearm"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_bullseye"));
		::Legends.Perks.grant(this, ::Legends.Perk.Rotation);
		::Legends.Perks.grant(this, ::Legends.Perk.Recover);

		if (::Legends.isLegendaryDifficulty())
		{
			::Legends.Perks.grant(this, ::Legends.Perk.LegendBallistics);
			::Legends.Traits.grant(this, ::Legends.Trait.Fearless);
		}
	}

	function assignRandomEquipment()
	{
		local dc = this.World.getTime().Days;
		local mn = this.World.Statistics.getFlags().getAsInt("ArenaRegularFightsWon");
		dc = this.Math.max(dc, mn * 3);

		// only arquebusiers of a noble house wear its colours, hired ones do not
		if (!this.Tactical.State.isScenarioMode())
		{
			local faction = this.World.FactionManager.getFaction(this.getFaction());

			if (faction != null && faction.getType() == this.Const.FactionType.NobleHouse)
			{
				local banner = faction.getBanner();
				this.m.Surcoat = banner;
				this.getSprite("surcoat").setBrush("surcoat_" + (banner < 10 ? "0" + banner : banner));
			}
		}

		this.m.Items.equip(this.new("scripts/items/weapons/ssu_matchlock"));
		this.m.Items.equip(this.new("scripts/items/ammo/ssu_lead_shot"));

		local weapons = [
			"weapons/dagger",
			"weapons/knife"
		];
		this.m.Items.addToBag(this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]));

		if (dc <= 80)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "padded_surcoat"],
				[1, "gambeson"]
			]));
			this.equipHelmet([
				[2, "mail_coif"],
				[1, "aketon_cap"],
				[1, "open_leather_cap"],
				[1, "headscarf"]
			]);
		}
		else if (dc <= 130)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "ssu_arbalester_armor_early"]
			]));
			this.equipHelmet([
				[1, "ssu_billman_helmet_low"]
			]);
		}
		else if (dc <= 180)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "ssu_arbalester_armor_mid"]
			]));
			this.equipHelmet([
				[1, "ssu_billman_helmet_early"]
			]);
		}
		else
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "ssu_arbalester_armor_late"]
			]));
			this.equipHelmet([
				[1, "ssu_billman_helmet_mid_chain"],
				[1, "ssu_billman_helmet_mid"]
			]);
		}
	}

	// every arquebusier wears the cap on top of whatever helmet he was issued
	function equipHelmet( _helmets )
	{
		local helmet = ::Legends.Items.pickHelmet(_helmets);

		if (helmet == null)
			return;

		if ("setUpgrade" in helmet)
			helmet.setUpgrade(this.new("scripts/items/legend_helmets/vanity/ssu_riflemans_cap"));

		this.m.Items.equip(helmet);
	}

	function makeMiniboss()
	{
		if (!this.actor.makeMiniboss())
			return false;

		this.getSprite("miniboss").setBrush("bust_miniboss");
		local item = this.m.Items.getItemAtSlot(this.Const.ItemSlot.Mainhand);

		if (item != null)
			this.m.Items.unequip(item);

		this.m.Items.equip(this.new("scripts/items/weapons/named/ssu_named_matchlock"));
		local ammo = this.m.Items.getItemAtSlot(this.Const.ItemSlot.Ammo);

		if (ammo != null)
			this.m.Items.unequip(ammo);

		this.m.Items.equip(this.new("scripts/items/ammo/ssu_tungsten_shot"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_anticipation"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_legend_ballistics"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_legend_hair_splitter"));
		return true;
	}

});