this.ssu_necro_banshee <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {
		Variant = 0
	},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.ssu_necro_banshee";
		this.m.Name = ::SSU.Strings.ssu_necro_banshee.Name;
		this.m.Icon = "ui/backgrounds/ssu_background_banshee.png";
		this.m.BackgroundDescription = ::SSU.Strings.ssu_necro_banshee.BackgroundDescription;
		this.m.GoodEnding = ::SSU.Strings.ssu_necro_banshee.GoodEnding;
		this.m.BadEnding = ::SSU.Strings.ssu_necro_banshee.BadEnding;
		this.m.HiringCost = 4000;
		this.m.DailyCost = 0;
		this.m.Excluded = [
			::Legends.Traits.getID(::Legends.Trait.Ailing),
			::Legends.Traits.getID(::Legends.Trait.Asthmatic),
			::Legends.Traits.getID(::Legends.Trait.Bleeder),
			::Legends.Traits.getID(::Legends.Trait.Bloodthirsty),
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
			::Legends.Traits.getID(::Legends.Trait.Fainthearted),
			::Legends.Traits.getID(::Legends.Trait.Fat),
			::Legends.Traits.getID(::Legends.Trait.FearBeasts),
			::Legends.Traits.getID(::Legends.Trait.FearGreenskins),
			::Legends.Traits.getID(::Legends.Trait.Fearless),
			::Legends.Traits.getID(::Legends.Trait.FearUndead),
			::Legends.Traits.getID(::Legends.Trait.Fragile),
			::Legends.Traits.getID(::Legends.Trait.Gluttonous),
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
			::Legends.Traits.getID(::Legends.Trait.LegendNyctophobia),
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
			this.Const.Attributes.Hitpoints,
			this.Const.Attributes.Fatigue,
			this.Const.Attributes.Bravery,
		];

		// Unit Visuals
		this.m.Faces = this.Const.Faces.AllWhiteMale;
		this.m.Hairs = null;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = null;
		this.m.BeardChance = 0;
		this.m.Bodies = this.Const.Bodies.Muscular;

		this.m.Names = this.Const.Strings.BansheeNames;
		this.m.Titles = this.Const.Strings.BansheeTitles;
		this.m.Level = this.Math.rand(2, 3);
		this.m.BackgroundType = this.Const.BackgroundType.Female | this.Const.BackgroundType.Performing | this.Const.BackgroundType.Outlaw;
		this.m.ProfessionTreeBranches = ::Legends.BackgroundProfessionTrees.SsuNecroSpirit.Profession;
		this.m.AlignmentMin = this.Const.LegendMod.Alignment.Dreaded;
		this.m.AlignmentMax = this.Const.LegendMod.Alignment.Merciless;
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
		this.pickRandomPerkTreeDynamic();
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
		return ::SSU.Strings.ssu_necro_banshee.Text;
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [ // 5-15 hp
				0,
				0
			],
			Bravery = [ // 75-100 bra
				45,
				60
			],
			Stamina = [ // 90-100 sta
				0,
				0
			],
			MeleeSkill = [ // 54-64 melee
				7,
				7
			],
			RangedSkill = [ // 35-48 ranged
				3,
				3
			],
			MeleeDefense = [ // 15-26 mdf
				15,
				21
			],
			RangedDefense = [ // 0-5 mdf
				0,
				0
			],
			Initiative = [ // 95-105 ini
				-5,
				5
			]
		};
		return c;
	}
	
	function onAddEquipment()
	{
	}

	function pickRandomPerkTreeDynamic()
	{
		this.m.Variant = this.Math.rand(0, 6);

		switch (this.m.Variant)
		{
			case 1:
			this.m.PerkTreeDynamic = {
				Weapon = [
					this.Const.Perks.PolearmTree
				],
				Defense = [
					this.Const.Perks.HeavyArmorTree
				],
				Traits = [
					this.Const.Perks.SturdyTree,
					this.Const.Perks.LargeTree
				],
				Class = [
					this.Const.Perks.GhostClassTree
				],
				Magic = []
			};
			break;

			case 2:
			this.m.PerkTreeDynamic = {
				Weapon = [
					this.Const.Perks.SwordTree,
					this.Const.Perks.DaggerTree,
					this.Const.Perks.ThrowingTree
				],
				Defense = [
					this.Const.Perks.LightArmorTree
				],
				Traits = [
					this.Const.Perks.FitTree,
					this.Const.Perks.ViciousTree
				],
				Class = [
					this.Const.Perks.GhostClassTree
				],
				Magic = []
			};
			break;

			case 3:
			this.m.PerkTreeDynamic = {
				Weapon = [
					this.Const.Perks.DaggerTree,
					this.Const.Perks.CleaverTree,
					this.Const.Perks.ThrowingTree
				],
				Defense = [
					this.Const.Perks.MediumArmorTree
				],
				Traits = [
					this.Const.Perks.IndestructibleTree,
					this.Const.Perks.CalmTree
				],
				Class = [
					this.Const.Perks.GhostClassTree
				],
				Magic = []
			};
			break;

			case 4:
			this.m.PerkTreeDynamic = {
				Weapon = [
					this.Const.Perks.SpearTree,
					this.Const.Perks.DaggerTree
				],
				Defense = [
					this.Const.Perks.MediumArmorTree
				],
				Traits = [
					this.Const.Perks.ViciousTree,
					this.Const.Perks.FastTree
				],
				Class = [
					this.Const.Perks.GhostClassTree
				],
				Magic = []
			};
			break;

			case 5:
			this.m.PerkTreeDynamic = {
				Weapon = [
					this.Const.Perks.FlailTree,
					this.Const.Perks.DaggerTree
				],
				Defense = [
					this.Const.Perks.LightArmorTree
				],
				Traits = [
					this.Const.Perks.AgileTree,
					this.Const.Perks.FitTree,
					this.Const.Perks.FastTree
				],
				Class = [
					this.Const.Perks.GhostClassTree
				],
				Magic = []
			};
			break;

			case 6:
			this.m.PerkTreeDynamic = {
				Weapon = [
					this.Const.Perks.ThrowingTree,
					this.Const.Perks.DaggerTree
				],
				Defense = [
					this.Const.Perks.LightArmorTree
				],
				Traits = [
					this.Const.Perks.ViciousTree,
					this.Const.Perks.InspirationalTree,
					this.Const.Perks.DeviousTree
				],
				Class = [
					this.Const.Perks.GhostClassTree
				],
				Magic = []
			};
			break;
		
			default:
			this.m.PerkTreeDynamic = {
				Weapon = [
					this.Const.Perks.HammerTree,
					this.Const.Perks.HammerClassTree
				],
				Defense = [
					this.Const.Perks.HeavyArmorTree
				],
				Traits = [
					this.Const.Perks.LargeTree,
					this.Const.Perks.IndestructibleTree
				],
				Class = [
					this.Const.Perks.GhostClassTree
				],
				Magic = []
			};
		}
	}

	function setNewBackgroundModifiers()
	{
		switch (this.m.Variant)
		{
		case 1: // legend_noble_2h
			this.m.Modifiers.ArmorParts = this.Const.LegendMod.ResourceModifiers.ArmorParts[1];
			this.m.Modifiers.Stash = this.Const.LegendMod.ResourceModifiers.Stash[2];
			this.m.Modifiers.Training = this.Const.LegendMod.ResourceModifiers.Training[1];
			break;

		case 2: // assassin_background
			this.m.Modifiers.Scout = this.Const.LegendMod.ResourceModifiers.Scout[3];
			this.m.Modifiers.Training = this.Const.LegendMod.ResourceModifiers.Training[1];
			break;

		case 3: // butcher_background
			this.m.Modifiers.Cooking = this.Const.LegendMod.ResourceModifiers.Cooking[1];
			this.m.Modifiers.Healing = this.Const.LegendMod.ResourceModifiers.Healing[1];
			this.m.Modifiers.Injury = this.Const.LegendMod.ResourceModifiers.Injury[2];
			this.m.Modifiers.Meds = this.Const.LegendMod.ResourceModifiers.Meds[1];
			break;

		case 4: // fisherman_background
			this.m.Modifiers.Cooking = this.Const.LegendMod.ResourceModifiers.Cooking[1];
			this.m.Modifiers.Stash = this.Const.LegendMod.ResourceModifiers.Stash[1];
			break;

		case 5: // juggler_background
			this.m.Modifiers.Haggle = this.Const.LegendMod.ResourceModifiers.Haggle[1];
			break;

		case 6: // pimp_background
			this.m.Modifiers.Haggle = this.Const.LegendMod.ResourceModifiers.Haggle[2];
			this.m.Modifiers.Stash = this.Const.LegendMod.ResourceModifiers.Stash[1];
			this.m.Modifiers.Meds = this.Const.LegendMod.ResourceModifiers.Meds[1];
			this.m.Modifiers.Scout = this.Const.LegendMod.ResourceModifiers.Scout[2];
			break;
	
		default: // legend_blacksmith_background
			this.m.Modifiers.ArmorParts = this.Const.LegendMod.ResourceModifiers.ArmorParts[3];
			this.m.Modifiers.Meds = this.Const.LegendMod.ResourceModifiers.Meds[1];
			this.m.Modifiers.Stash = this.Const.LegendMod.ResourceModifiers.Stash[2];
			this.m.Modifiers.Repair = this.Const.LegendMod.ResourceModifiers.Repair[3];
			this.m.Modifiers.Salvage = this.Const.LegendMod.ResourceModifiers.Salvage[3];
			this.m.Modifiers.Crafting = this.Const.LegendMod.ResourceModifiers.Crafting[2];
			this.m.Modifiers.Haggle = this.Const.LegendMod.ResourceModifiers.Haggle[1];
			this.m.Modifiers.ToolConsumption = this.Const.LegendMod.ResourceModifiers.ToolConsumption[3];
		}
	}

	function onSerialize( _out )
	{
		this.character_background.onSerialize(_out);
		_out.writeU8(this.m.Variant);
	}

	function onDeserialize( _in )
	{
		this.character_background.onDeserialize(_in);
		this.m.Variant = _in.readU8();
		this.setNewBackgroundModifiers();
	}
});

