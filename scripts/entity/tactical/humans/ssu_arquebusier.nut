this.ssu_arquebusier <- this.inherit("scripts/entity/tactical/human", {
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
		local banner = null;

		if (!this.Tactical.State.isScenarioMode())
		{
			local faction = this.World.FactionManager.getFaction(this.getFaction());

			if (faction != null && faction.getType() == this.Const.FactionType.NobleHouse)
			{
				banner = faction.getBanner();
				this.m.Surcoat = banner;
				this.getSprite("surcoat").setBrush("surcoat_" + (banner < 10 ? "0" + banner : banner));
			}
		}

		this.m.Items.equip(this.new("scripts/items/weapons/ssu_arquebus"));
		this.m.Items.equip(this.new("scripts/items/ammo/ssu_lead_shot"));

		local weapons = [
			"weapons/dagger",
			"weapons/knife"
		];
		this.m.Items.addToBag(this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]));

		local outfit = ::Legends.Items.pickOutfit(this.Const.RandomizedCharacterInfo[this.Const.EntityType.NobleSureshot].Outfits);
		local armor = outfit[0];
		local helmet = outfit[1];

		if (armor != null)
		{
			local tabard = armor.getUpgrade(this.Const.Items.ArmorUpgrades.Tabard);

			if (banner != null && tabard != null)
				tabard.setVariant(banner);

			this.m.Items.equip(armor);
		}

		if (helmet != null)
		{
			local helm = helmet.getUpgrade(this.Const.Items.HelmetUpgrades.Helm);

			if (banner != null && helm != null && helm.getID() == "armor.head.legend_helmet_sallet")
				helm.setVariant(this.Const.FacColors.EliteSallet[banner]);

			helmet.removeUpgrade(this.Const.Items.HelmetUpgrades.Vanity, true);
			helmet.setUpgrade(this.new("scripts/items/legend_helmets/vanity/ssu_arquebusiers_cap"));
			this.m.Items.equip(helmet);
		}

		this.m.Items.updateAppearance();
	}

	function makeMiniboss()
	{
		if (!this.actor.makeMiniboss())
			return false;

		this.getSprite("miniboss").setBrush("bust_miniboss");
		local item = this.m.Items.getItemAtSlot(this.Const.ItemSlot.Mainhand);

		if (item != null)
			this.m.Items.unequip(item);

		this.m.Items.equip(this.new("scripts/items/weapons/named/ssu_named_arquebus"));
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