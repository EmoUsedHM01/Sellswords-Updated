::SSU.SpecialPerks <- [
	{ Attribute = ::Const.Attributes.Hitpoints, Perk = ::Const.Perks.PerkDefs.SsuSpecialHitpoints },
	{ Attribute = ::Const.Attributes.Bravery, Perk = ::Const.Perks.PerkDefs.SsuSpecialResolve },
	{ Attribute = ::Const.Attributes.Fatigue, Perk = ::Const.Perks.PerkDefs.SsuSpecialFatigue },
	{ Attribute = ::Const.Attributes.Initiative, Perk = ::Const.Perks.PerkDefs.SsuSpecialInitiative },
	{ Attribute = ::Const.Attributes.MeleeSkill, Perk = ::Const.Perks.PerkDefs.SsuSpecialMeleeskill },
	{ Attribute = ::Const.Attributes.RangedSkill, Perk = ::Const.Perks.PerkDefs.SsuSpecialRangedskill },
	{ Attribute = ::Const.Attributes.MeleeDefense, Perk = ::Const.Perks.PerkDefs.SsuSpecialMeleedefense },
	{ Attribute = ::Const.Attributes.RangedDefense, Perk = ::Const.Perks.PerkDefs.SsuSpecialRangeddefense }
];

::SSU.SpecialPerkStars <- 3;
::SSU.SpecialPerkRow <- 6;

// the same perks just as a tree for cheaty Breditor users
::Const.Perks.SsuSpecialTree <- {
	ID = "SsuSpecialTree",
	Descriptions = [""],
	Name = ::SSU.Strings.ssu_z_perks_tree_special.Name,
	Tree = [
		[], [], [], [], [], [],
		::SSU.SpecialPerks.map(@(_special) _special.Perk)
	]
};

::Const.Perks.SpecialTrees <- {
	Tree = [
		::Const.Perks.SsuSpecialTree
	]
};
