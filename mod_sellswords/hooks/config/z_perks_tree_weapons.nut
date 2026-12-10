// Axe tree
::Const.Perks.AxeTree.Tree[5].push(::Const.Perks.PerkDefs.SsuHackSpm);

// Dagger tree
::Const.Perks.DaggerTree.Tree[4].push(::Const.Perks.PerkDefs.SsuFob);

// Polearm tree, the SSU Reach Advantage takes the place of the vanilla one
::Const.Perks.PolearmTree.Tree[0].push(::Const.Perks.PerkDefs.SsuRetrofithooks);
::Mod_Sellswords.HookHelper.replacePerkInTree(::Const.Perks.PolearmTree, ::Const.Perks.PerkDefs.ReachAdvantage, ::Const.Perks.PerkDefs.SsuReachadvantage);
// Assistance in row 7 takes the place of Push the Advantage in row 5
local row = ::Const.Perks.PolearmTree.Tree[4];
local index = row.find(::Const.Perks.PerkDefs.LegendPushTheAdvantage);

if (index != null)
	row.remove(index);

::Const.Perks.PolearmTree.Tree[6].push(::Const.Perks.PerkDefs.SsuAssistance);

// Bow tree
::Const.Perks.BowTree.Tree[2].push(::Const.Perks.PerkDefs.SsuParthianshot);

// Firearm tree
::Const.Perks.FirearmTree <- {
	ID = "FirearmTree",
	Name = ::Mod_Sellswords.Strings.ssu_firearms.TreeName,
	Icon = "ui/perks/ssu_mastery_firearm.png",
	Descriptions = ::Mod_Sellswords.Strings.ssu_firearms.TreeDescriptions,
	Attributes = clone ::Legends.Backgrounds.EmptyAttr,
	Tree = [
		[],
		[::Const.Perks.PerkDefs.SsuTakeAim],
		[],
		[::Const.Perks.PerkDefs.SsuMasteryFirearm],
		[::Const.Perks.PerkDefs.LegendHeightenedReflexes, ::Const.Perks.PerkDefs.LegendKeenEyesight],
		[],
		[]
	]
};

::Const.Perks.WeaponTrees.Tree.push(::Const.Perks.FirearmTree);
::Const.Perks.RangedWeaponTrees.Tree.push(::Const.Perks.FirearmTree);

foreach (background in ["LegendConscript", "LegendConscriptRanged", "LegendInventor", "LegendAlchemist", "Manhunter"])
{
	local weapons = ::Legends.BackgroundPerkTrees[background].Weapon;

	if (weapons.find(::Const.Perks.FirearmTree) == null)
		weapons.push(::Const.Perks.FirearmTree);
}
