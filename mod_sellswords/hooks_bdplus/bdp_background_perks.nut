::Mod_Sellswords.setupBackground("scripts/skills/backgrounds/blade_dancer_background", ["scripts/skills/perks/perk_duelist"], [{def = ::Legends.Perk.Duelist, level = 0, optional = false}]);

::Mod_Sellswords.setupBackground("scripts/skills/backgrounds/crownling_background", ["scripts/skills/perks/perk_legend_back_to_basics"], [{def = ::Legends.Perk.LegendBackToBasics, level = 0, optional = false}]);

::Mod_Sellswords.setupBackground("scripts/skills/backgrounds/indemnifier_background", ["scripts/skills/perks/perk_legend_perfect_fit"], [{def = ::Legends.Perk.LegendPerfectFit, level = 0, optional = false}]);

::Mod_Sellswords.setupBackground("scripts/skills/backgrounds/priest_background", ["scripts/skills/perks/perk_legend_holy_flame"], [{def = ::Legends.Perk.LegendHolyFlame, level = 0, optional = false}]);

::Mod_Sellswords.setupBackground("scripts/skills/backgrounds/treasure_hunter_background", ["scripts/skills/perks/perk_legend_nightvision"], [{def = ::Legends.Perk.LegendNightvision, level = 0, optional = false}]);

if ("Crownling" in ::Legends.BackgroundPerkTrees)
{
	local trees = ::Legends.BackgroundPerkTrees.Crownling;
	trees.Weapon = clone trees.Weapon;

	if (trees.Weapon.find(::Const.Perks.FirearmTree) == null)
		trees.Weapon.push(::Const.Perks.FirearmTree);
}
