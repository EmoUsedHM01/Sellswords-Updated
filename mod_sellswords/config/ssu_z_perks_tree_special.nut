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

// the same perks as trees for cheaty Breditor users
::Const.Perks.SpecialTrees <- {
	Tree = []
};

for (local page = 0; page * 4 < ::SSU.SpecialPerks.len(); ++page)
{
	local id = "SsuSpecialTree" + (page + 1);
	::Const.Perks[id] <- {
		ID = id,
		Descriptions = [""],
		Name = ::SSU.Strings.ssu_z_perks_tree_special.Name + " " + (page + 1),
		Tree = [
			[], [], [], [], [], [],
			::SSU.SpecialPerks.slice(page * 4, ::Math.min(::SSU.SpecialPerks.len(), page * 4 + 4)).map(@(_special) _special.Perk)
		]
	};
	::Const.Perks.SpecialTrees.Tree.push(::Const.Perks[id]);
}
