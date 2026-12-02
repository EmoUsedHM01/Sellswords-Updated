// The three Cabal necromancers get dynamic trees instead of their small fixed ones, each with a magic tree of their own spells
local S = ::Mod_Sellswords.Strings.ssu_z_cabal_perk_trees;
local P = ::Legends.Perk;
local icon = @(_perk) ::Const.Perks.PerkDefObjects[_perk].Icon;

::Const.Perks.PreserverMagicTree <- {
	ID = "PreserverMagicTree",
	Name = S.PreserverName,
	Icon = icon(P.LegendConservation),
	Descriptions = S.PreserverDescriptions,
	Tree = [
		[P.LegendConservation],
		[],
		[],
		[],
		[],
		[P.LegendReclamation],
		[]
	]
};

::Const.Perks.PuppetMasterMagicTree <- {
	ID = "PuppetMasterMagicTree",
	Name = S.PuppetMasterName,
	Icon = icon(P.LegendPossession),
	Descriptions = S.PuppetMasterDescriptions,
	Tree = [
		[P.LegendPossession],
		[P.LegendWither],
		[P.LegendRust],
		[],
		[P.LegendInsectSwarm],
		[P.LegendDrainingTouch, P.LegendViolentDecomposition],
		[P.LegendMiasma, P.LegendDeathTouch]
	]
};

// SSU's summons replace Legends' Mold Carrion, Fashion Body and Remake Man
::Const.Perks.ReanimatorMagicTree <- {
	ID = "ReanimatorMagicTree",
	Name = S.ReanimatorName,
	Icon = icon(P.SsuNecroSummonZombie),
	Descriptions = S.ReanimatorDescriptions,
	Tree = [
		[P.SsuNecroSummonZombie],
		[],
		[P.SsuNecroSummonZombieDog],
		[P.LegendExtendedAura],
		[P.LegendReclamation],
		[P.SsuNecroSummonSkeleton],
		[P.LegendManipulative]
	]
};

::Legends.BackgroundPerkTrees.LegendPreserver <- {
	Weapon = [
		::Const.Perks.CleaverTree,
		::Const.Perks.PolearmTree,
		::Const.Perks.SlingTree,
		::Const.Perks.CrossbowTree
	],
	Defense = [
		::Const.Perks.ClothArmorTree,
		::Const.Perks.LightArmorTree
	],
	Traits = [
		::Const.Perks.IntelligentTree,
		::Const.Perks.CalmTree,
		::Const.Perks.InspirationalTree,
		::Const.Perks.SturdyTree,
		::Const.Perks.AgileTree
	],
	Class = [],
	Magic = [
		::Const.Perks.StavesMagicTree,
		::Const.Perks.PreserverMagicTree
	]
};

::Legends.BackgroundPerkTrees.LegendPuppetMaster <- {
	Weapon = [
		::Const.Perks.DaggerTree,
		::Const.Perks.MaceTree,
		::Const.Perks.CleaverTree,
		::Const.Perks.ThrowingTree,
		::Const.Perks.ShieldTree
	],
	Defense = [
		::Const.Perks.MediumArmorTree,
		::Const.Perks.HeavyArmorTree
	],
	Traits = [
		::Const.Perks.LargeTree,
		::Const.Perks.IndestructibleTree,
		::Const.Perks.CalmTree,
		::Const.Perks.ViciousTree
	],
	Class = [],
	Magic = [
		::Const.Perks.StavesMagicTree,
		::Const.Perks.PuppetMasterMagicTree
	]
};

::Legends.BackgroundPerkTrees.LegendReanimator <- {
	Weapon = [
		::Const.Perks.DaggerTree,
		::Const.Perks.MaceTree,
		::Const.Perks.CleaverTree,
		::Const.Perks.PolearmTree,
		::Const.Perks.ShieldTree
	],
	Defense = [
		::Const.Perks.ClothArmorTree,
		::Const.Perks.LightArmorTree
	],
	Traits = [
		::Const.Perks.IntelligentTree,
		::Const.Perks.CalmTree,
		::Const.Perks.ViciousTree,
		::Const.Perks.IndestructibleTree
	],
	Class = [],
	Magic = [
		::Const.Perks.StavesMagicTree,
		::Const.Perks.ReanimatorMagicTree
	]
};

// the Cabal's puppets get the Wiederganger tree like SSU's own zombies
::Legends.BackgroundPerkTrees.LegendPuppet.Class.push(::Const.Perks.ZombieClassTree);

// without a fixed tree the background builds one from the trees above
foreach (background in ["legend_preserver", "legend_puppet_master", "legend_reanimator"])
{
	::Mod_Sellswords.HooksMod.hook("scripts/skills/backgrounds/" + background + "_background", function ( q )
	{
		q.create = @(__original) function()
		{
			__original();
			this.m.CustomPerkTree = null;
		}
	});
}
