this.ssu_necro_zombie <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.ssu_necro_zombie";
		this.m.Name = ::SSU.Strings.ssu_necro_zombie.Name;
		this.m.Icon = "ui/backgrounds/background_zombie.png";
		this.m.BackgroundDescription = ::SSU.Strings.ssu_necro_zombie.BackgroundDescription;
		this.m.GoodEnding = ::SSU.Strings.ssu_necro_zombie.GoodEnding;
		this.m.BadEnding = ::SSU.Strings.ssu_necro_zombie.BadEnding;
		this.m.HiringCost = 0;
		this.m.DailyCost = 0;
		this.m.Excluded = [
			::Legends.Traits.getID(::Legends.Trait.Ailing),
			::Legends.Traits.getID(::Legends.Trait.Asthmatic),
			::Legends.Traits.getID(::Legends.Trait.Bleeder),
			::Legends.Traits.getID(::Legends.Trait.Brave),
			::Legends.Traits.getID(::Legends.Trait.Bright),
			::Legends.Traits.getID(::Legends.Trait.Cocky),
			::Legends.Traits.getID(::Legends.Trait.Craven),
			::Legends.Traits.getID(::Legends.Trait.Dastard),
			::Legends.Traits.getID(::Legends.Trait.Deathwish),
			::Legends.Traits.getID(::Legends.Trait.Determined),
			::Legends.Traits.getID(::Legends.Trait.Dexterous),
			::Legends.Traits.getID(::Legends.Trait.Disloyal),
			::Legends.Traits.getID(::Legends.Trait.Drunkard),
			::Legends.Traits.getID(::Legends.Trait.Dumb),
			::Legends.Traits.getID(::Legends.Trait.EagleEyes),
			::Legends.Traits.getID(::Legends.Trait.Fainthearted),
			::Legends.Traits.getID(::Legends.Trait.Fat),
			::Legends.Traits.getID(::Legends.Trait.FearBeasts),
			::Legends.Traits.getID(::Legends.Trait.FearGreenskins),
			::Legends.Traits.getID(::Legends.Trait.Fearless),
			::Legends.Traits.getID(::Legends.Trait.FearUndead),
			::Legends.Traits.getID(::Legends.Trait.Greedy),
			::Legends.Traits.getID(::Legends.Trait.HateBeasts),
			::Legends.Traits.getID(::Legends.Trait.HateGreenskins),
			::Legends.Traits.getID(::Legends.Trait.HateUndead),
			::Legends.Traits.getID(::Legends.Trait.Impatient),
			::Legends.Traits.getID(::Legends.Trait.Insecure),
			::Legends.Traits.getID(::Legends.Trait.IronJaw),
			::Legends.Traits.getID(::Legends.Trait.IronLungs),
			::Legends.Traits.getID(::Legends.Trait.Irrational),
			::Legends.Traits.getID(::Legends.Trait.LegendAmbitious),
			::Legends.Traits.getID(::Legends.Trait.LegendCharming),
			::Legends.Traits.getID(::Legends.Trait.LegendDoubleTongued),
			::Legends.Traits.getID(::Legends.Trait.LegendFearNobles),
			::Legends.Traits.getID(::Legends.Trait.LegendHateNobles),
			::Legends.Traits.getID(::Legends.Trait.LegendPragmatic),
			::Legends.Traits.getID(::Legends.Trait.LegendSeductive),
			::Legends.Traits.getID(::Legends.Trait.LegendSlack),
			::Legends.Traits.getID(::Legends.Trait.LegendSteadyHands),
			::Legends.Traits.getID(::Legends.Trait.LegendSureshot),
			::Legends.Traits.getID(::Legends.Trait.LegendTalented),
			::Legends.Traits.getID(::Legends.Trait.LegendUnpredictable),
			::Legends.Traits.getID(::Legends.Trait.Loyal),
			::Legends.Traits.getID(::Legends.Trait.NightBlind),
			::Legends.Traits.getID(::Legends.Trait.NightOwl),
			::Legends.Traits.getID(::Legends.Trait.Optimist),
			::Legends.Traits.getID(::Legends.Trait.Paranoid),
			::Legends.Traits.getID(::Legends.Trait.Pessimist),
			::Legends.Traits.getID(::Legends.Trait.Quick),
			::Legends.Traits.getID(::Legends.Trait.Spartan),
			::Legends.Traits.getID(::Legends.Trait.Superstitious),
			::Legends.Traits.getID(::Legends.Trait.Swift),
			::Legends.Traits.getID(::Legends.Trait.Teamplayer),
			::Legends.Traits.getID(::Legends.Trait.Weasel)
		];

		this.m.ExcludedTalents = [
			this.Const.Attributes.Fatigue,
			this.Const.Attributes.Initiative,
			this.Const.Attributes.RangedSkill,
			this.Const.Attributes.RangedDefense,
		];

		// Unit Visuals
		this.m.Faces = this.Const.Faces.AllWhiteMale;
		this.m.Hairs = this.Const.Hair.CommonMale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = this.Const.Beards.All;
		this.m.Bodies = this.Const.Bodies.Muscular;
		
		this.m.BackgroundType = this.Const.BackgroundType.Untalented | this.Const.BackgroundType.Outlaw;
		this.m.ProfessionTreeBranches = ::Legends.BackgroundProfessionTrees.SsuNecroBeast.Profession;
		this.m.AlignmentMin = this.Const.LegendMod.Alignment.Dreaded;
		this.m.AlignmentMax = this.Const.LegendMod.Alignment.Merciless;
		this.m.Modifiers.Stash = this.Const.LegendMod.ResourceModifiers.Stash[1];
		this.m.Modifiers.Cooking = this.Const.LegendMod.ResourceModifiers.Cooking[1];
		this.m.Modifiers.Scout = this.Const.LegendMod.ResourceModifiers.Scout[1];
		this.m.Modifiers.Terrain = [
				0.0, // ?
				0.0, //ocean
				0.0, //plains
				0.0, //swamp
				0.0, //hills
				0.0, //forest
				0.0, //forest
				0.0, //forest_leaves
				0.0, //autumn_forest
				0.0, //mountains
				0.0, // ?
				0.0, //farmland
				0.0, //snow
				0.0, //badlands
				0.0, //highlands
				0.0, //stepps
				0.0, //ocean
				0.0, //desert
				0.0 //oasis
			];
		this.m.PerkTreeDynamic = {
			Weapon = [
				this.Const.Perks.AxeTree,
				this.Const.Perks.MaceTree,
				this.Const.Perks.FlailTree,
				this.Const.Perks.HammerTree
			],
			Defense = [
				this.Const.Perks.ShieldTree
			],
			Traits = [
				this.Const.Perks.MartyrTree,
				this.Const.Perks.LargeTree,
				this.Const.Perks.IndestructibleTree
			],
			Class = [
				this.Const.Perks.ZombieClassTree
			],
			Magic = []
		};
	}
	
	function getTooltip()
	{
		local ret = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			}
		];
		
		if (this.getContainer() == null || this.getContainer().getActor() == null)
			return ret;

		ret.extend(this.getAttributesTooltip());
		return ret;
	}

	function onBuildDescription()
	{
		return ::SSU.Strings.ssu_necro_zombie.Text;
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				25,
				45
			],
			Bravery = [
				0,
				0
			],
			Stamina = [
				5,
				8
			],
			MeleeSkill = [
				0,
				0
			],
			RangedSkill = [
				-15,
				0
			],
			MeleeDefense = [
				-5,
				2
			],
			RangedDefense = [
				-5,
				-5
			],
			Initiative = [
				-10,
				0
			]
		};
		return c;
	}

	function onAdded()
	{
		this.character_background.onAdded();
	}
	
	function buildAttributes(_tag = null, _attrs = null)
	{
		return this.character_background.buildAttributes("zombie", _attrs);
	}
	
	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local weapons = [
			"weapons/wooden_stick",
			"weapons/wooden_flail",
			"weapons/shortsword",
			"weapons/hatchet",
			"weapons/boar_spear"
		];
		items.equip(this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]));
		
		if (items.getItemAtSlot(this.Const.ItemSlot.Offhand) == null)
			if (this.Math.rand(1, 100) <= 66)
				items.equip(this.new("scripts/items/shields/wooden_shield_old"));

		items.equip(::Legends.Items.pickArmor([
			[
				4,
				"leather_tunic"
			],
			[
				4,
				"linen_tunic"
			],
			[
				3,
				"sackcloth"
			],
			[
				3,
				"padded_surcoat"
			],
			[
				2,
				"leather_wraps"
			],
			[
				2,
				"monk_robe"
			],
			[
				2,
				"apron"
			],
			[
				2,
				"butcher_apron"
			],
			[
				1,
				"cultist_leather_robe"
			]
		]));
		local item = ::Legends.Items.pickHelmet([
			[
				67,
				""
			],
			[
				7,
				"hood"
			],
			[
				7,
				"straw_hat"
			],
			[
				7,
				"aketon_cap"
			],
			[
				7,
				"full_aketon_cap"
			],
			[
				7,
				"open_leather_cap"
			],
			[
				7,
				"full_leather_cap"
			],
			[
				4,
				"headscarf"
			],
			[
				4,
				"cultist_hood"
			],
			[
				4,
				"witchhunter_hat"
			],
			[
				1,
				"cultist_leather_hood"
			]
		]);

		if (item != null)
			items.equip(item);
	}
	
});