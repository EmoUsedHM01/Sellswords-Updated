foreach (key in ["Paladin", "PaladinOld"])
{
	if (!(key in ::Legends.BackgroundPerkTrees))
		continue;

	::Legends.BackgroundPerkTrees[key].Defense = [
		::Const.Perks.LightArmorTree,
		::Const.Perks.MediumArmorTree,
		::Const.Perks.HeavyArmorTree
	];
}
