this.ssu_the_blade_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.ssu_the_blade";
		this.m.Name = ::SSU.Strings.ssu_the_blade_background.Name;
		this.m.Icon = "ui/backgrounds/ssu_the_blade.png";
		this.m.BackgroundDescription = ::SSU.Strings.ssu_the_blade_background.BackgroundDescription;
		this.m.GoodEnding = ::SSU.Strings.ssu_the_blade_background.GoodEnding;
		this.m.BadEnding = ::SSU.Strings.ssu_the_blade_background.BadEnding;
		this.m.HiringCost = 0;
		this.m.DailyCost = 0;
		this.m.Excluded = [
			::Legends.Traits.getID(::Legends.Trait.Ailing),
			::Legends.Traits.getID(::Legends.Trait.Asthmatic),
			::Legends.Traits.getID(::Legends.Trait.Bleeder),
			::Legends.Traits.getID(::Legends.Trait.Clubfooted),
			::Legends.Traits.getID(::Legends.Trait.Clumsy),
			::Legends.Traits.getID(::Legends.Trait.Craven),
			::Legends.Traits.getID(::Legends.Trait.Dastard),
			::Legends.Traits.getID(::Legends.Trait.Disloyal),
			::Legends.Traits.getID(::Legends.Trait.EagleEyes),
			::Legends.Traits.getID(::Legends.Trait.Fainthearted),
			::Legends.Traits.getID(::Legends.Trait.FearBeasts),
			::Legends.Traits.getID(::Legends.Trait.FearGreenskins),
			::Legends.Traits.getID(::Legends.Trait.FearUndead),
			::Legends.Traits.getID(::Legends.Trait.Fragile),
			::Legends.Traits.getID(::Legends.Trait.Greedy),
			::Legends.Traits.getID(::Legends.Trait.Hesitant),
			::Legends.Traits.getID(::Legends.Trait.Insecure),
			::Legends.Traits.getID(::Legends.Trait.Irrational),
			::Legends.Traits.getID(::Legends.Trait.LegendFearNobles),
			::Legends.Traits.getID(::Legends.Trait.LegendLight),
			::Legends.Traits.getID(::Legends.Trait.LegendSteadyHands),
			::Legends.Traits.getID(::Legends.Trait.LegendSureshot),
			::Legends.Traits.getID(::Legends.Trait.Loyal),
			::Legends.Traits.getID(::Legends.Trait.NightBlind),
			::Legends.Traits.getID(::Legends.Trait.Old),
			::Legends.Traits.getID(::Legends.Trait.Teamplayer),
			::Legends.Traits.getID(::Legends.Trait.Tiny),
			::Legends.Traits.getID(::Legends.Trait.Weasel)
		];

		this.m.Faces = this.Const.Faces.SmartMale;
		this.m.Hairs = this.Const.Hair.TidyMale;
		this.m.HairColors = this.Const.HairColors.Old;
		this.m.Beards = this.Const.Beards.All;
		this.m.Bodies = this.Const.Bodies.Muscular;

		this.m.Level = 1;
		this.m.ProfessionTreeBranches = ::Legends.BackgroundProfessionTrees.Swordmaster.Profession;
		this.m.BackgroundType = ::Const.BackgroundType.Combat | ::Const.BackgroundType.Ranger | ::Const.BackgroundType.Crusader | ::Const.BackgroundType.Educated;
		this.m.AlignmentMin = ::Const.LegendMod.Alignment.Cruel;
		this.m.AlignmentMax = ::Const.LegendMod.Alignment.Chivalrous;

		this.m.Modifiers.Training = this.Const.LegendMod.ResourceModifiers.Training[3];
		this.m.Modifiers.Repair = this.Const.LegendMod.ResourceModifiers.Repair[1];

		this.m.PerkTreeDynamicMins.Weapon = 3;
		this.m.PerkTreeDynamic = {
			Weapon = [
				this.Const.Perks.SwordTree,
				this.Const.Perks.DaggerTree,
				this.Const.Perks.CleaverTree
			],
			Defense = [
				this.Const.Perks.MediumArmorTree,
				this.Const.Perks.LightArmorTree,
				this.Const.Perks.ClothArmorTree
			],
			Traits = [
				this.Const.Perks.TrainedTree,
				this.Const.Perks.AgileTree,
				this.Const.Perks.CalmTree,
				this.Const.Perks.FastTree
			],
			Class = [],
			Magic = [
				this.Const.Perks.ImmortalMagicTree
			]
		};
	}

	function setGender( _gender = -1 )
	{
		if (_gender == -1)
			_gender = this.randomizeHumanGender();

		this.setBodyCharacteristics(_gender, _gender ? {
			Bodies = ::Const.Bodies.FemaleMuscular,
			Faces = ::Const.Faces.OldFemale,
			HairColors = ::Const.HairColors.Old
		} : {
			Bodies = ::Const.Bodies.Muscular,
			Faces = ::Const.Faces.SmartMale,
			Hairs = ::Const.Hair.TidyMale,
			HairColors = ::Const.HairColors.Old
		});

		if (_gender)
			this.m.Names = ::Const.Strings.LadyNames;
	}

	function getTooltip()
	{
		local ret = this.character_background.getTooltip();
		ret.push({
			id = 13,
			type = "text",
			icon = "ui/icons/regular_damage.png",
			text = ::SSU.Strings.ssu_the_blade_background.Tooltip
		});
		return ret;
	}

	function onUpdate( _properties )
	{
		this.character_background.onUpdate(_properties);
		_properties.FatigueToInitiativeRate *= 0.5;
	}

	function onBuildDescription()
	{
		return ::SSU.Strings.ssu_the_blade_background.Text;
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				0,
				5
			],
			Bravery = [
				12,
				15
			],
			Stamina = [
				5,
				10
			],
			MeleeSkill = [
				25,
				32
			],
			RangedSkill = [
				-22,
				-17
			],
			MeleeDefense = [
				17,
				21
			],
			RangedDefense = [
				0,
				3
			],
			Initiative = [
				15,
				20
			]
		};
		return c;
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		items.equip(this.new("scripts/items/weapons/fencing_sword"));
		items.equip(::Legends.Items.pickArmor([[ 1, "ssu_sellsword_armor_light_high_ni" ]]));
		items.equip(::Legends.Items.pickHelmet([[ 1, "greatsword_hat" ]]));
	}

});
