this.ssu_brigand_captain <- this.inherit("scripts/entity/tactical/enemies/ssu_brigand", {
	m = {},
	function getActorValues()
	{
		return this.Const.Tactical.Actor.SsuBrigandCaptain;
	}

	function getEntityType()
	{
		return this.Const.EntityType.SsuBrigandCaptain;
	}

	function create()
	{
		this.m.IsVeteran = true;
		this.m.Name = this.generateName();
		this.m.IsGeneratingKillName = false;
		this.ssu_brigand.create();
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/ssu_brigand_captain_agent");
		this.m.AIAgent.setActor(this);
	}

	function generateName()
	{
		local vars = [
			[
				"randomname",
				this.Const.Strings.CharacterNames[this.Math.rand(0, this.Const.Strings.CharacterNames.len() - 1)]
			],
			[
				"randomtown",
				this.Const.World.LocationNames.VillageWestern[this.Math.rand(0, this.Const.World.LocationNames.VillageWestern.len() - 1)]
			]
		];
		return this.buildTextFromTemplate(this.Const.Strings.BanditLeaderNames[this.Math.rand(0, this.Const.Strings.BanditLeaderNames.len() - 1)], vars);
	}

	function onInit()
	{
		this.ssu_brigand.onInit();
		::Legends.Perks.grant(this, ::Legends.Perk.Nimble);
		::Legends.Perks.grant(this, ::Legends.Perk.Captain);
		::Legends.Perks.grant(this, ::Legends.Perk.LegendAmbidextrous);
		::Legends.Perks.grant(this, ::Legends.Perk.LegendFlux);
	}

	function assignRandomEquipment()
	{
		local blades = [
			"weapons/falchion",
			"weapons/scimitar"
		];
		local blade = blades[this.Math.rand(0, blades.len() - 1)];
		this.m.Items.equip(this.new("scripts/items/weapons/ssu_flintlocks"));
		this.m.Items.equip(this.new("scripts/items/ammo/ssu_lead_shot"));

		for (local i = 0; i < 2; ++i)
			this.m.Items.addToBag(this.new("scripts/items/" + blade));

		this.m.Items.equip(::Legends.Items.pickArmor([
			[1, "ssu_brigand_captain_armor"]
		]));
		local helmet = ::Legends.Items.pickHelmet([
			[1, "ssu_brigand_captain_helmet"]
		]);

		if (helmet != null)
			this.m.Items.equip(helmet);

		if (this.m.IsMiniboss)
			this.assignChampionEquipment();
	}

	function assignChampionEquipment()
	{
		local r = this.Math.rand(1, 3);
		local armor = this.m.Items.getItemAtSlot(this.Const.ItemSlot.Body);
		local helmet = this.m.Items.getItemAtSlot(this.Const.ItemSlot.Head);

		if (r == 2 && armor != null)
		{
			armor.removeUpgrade(this.Const.Items.ArmorUpgrades.Plate, true);
			armor.setUpgrade(this.new("scripts/items/legend_armor/plate/legend_armor_leather_brigandine_named"));
			return;
		}

		if (r == 3 && helmet != null)
		{
			helmet.removeUpgrade(this.Const.Items.HelmetUpgrades.Helm, true);
			helmet.setUpgrade(this.new("scripts/items/legend_helmets/helm/legend_helmet_sallet_named"));
			return;
		}

		local swords = [
			"weapons/named/named_sword",
			"weapons/named/named_shamshir"
		];
		local blades = this.m.Items.getAllItemsAtSlot(this.Const.ItemSlot.Bag);

		if (blades.len() != 0)
			this.m.Items.removeFromBag(blades[0]);

		this.m.Items.addToBag(this.new("scripts/items/" + swords[this.Math.rand(0, swords.len() - 1)]));
	}

	function makeMiniboss()
	{
		if (!this.actor.makeMiniboss())
			return false;

		this.getSprite("miniboss").setBrush("bust_miniboss");
		return true;
	}

});
