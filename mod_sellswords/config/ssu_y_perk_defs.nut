local perks = {
	SsuBackswing = {},
	SsuHackSpm = {},
	SsuFob = {},
	SsuTotalcover = {},
	SsuGuardian = {},
	SsuFurinkazan = {},
	SsuGrandslam = {},
	SsuArmorMasteryCloth = {},
	SsuArmorMasteryLight = {},
	SsuArmorMasteryMedium = {},
	SsuArmorMasteryHeavy = {},
	SsuClarity = {},
	SsuSignaturemove = {},
	SsuSpecialResolve = {},
	SsuSpecialInitiative = {},
	SsuSpecialHitpoints = {},
	SsuSpecialFatigue = {},
	SsuSpecialMeleeskill = {},
	SsuSpecialRangedskill = {},
	SsuSpecialRangeddefense = {},
	SsuRetrofithooks = {},
	SsuIrresistibleimpulse = {},
	SsuAudaciouscharge = {},
	SsuBattlerhaposdy = {},
	SsuPerseverance = {},
	SsuIronsideweak = {
		Icon = "ui/perks/perk_56.png",
		IconDisabled = "ui/perks/perk_56_sw.png"
	},
	SsuBruiser = {},
	SsuTrumpcard = {
		Icon = "ui/perks/perk_56.png",
		IconDisabled = "ui/perks/perk_56_sw.png"
	},
	SsuHonorheritage = {},
	SsuBlock = {},
	SsuDiscipline = {},
	SsuRavager = {
		Icon = "ui/perks/perk_56.png",
		IconDisabled = "ui/perks/perk_56_sw.png"
	},
	SsuAssistance = {},
	SsuParthianshot = {
		Icon = "ui/perks/legend_horse_parthian_shot.png",
		IconDisabled = "ui/perks/legend_horse_parthian_shot_bw.png"
	},
	SsuDryadSummonSnake = {},
	SsuDryadSummonLindwurm = {},
	SsuDryadSummonWolf = {},
	SsuDryadSummonUnhold = {},
	SsuDryadForestBlessing = {},
	SsuDryadNaturalRegrowth = {},
	SsuTakeAim = {},
	SsuMasteryFirearm = {}
};

// Legends would name them after the table key, the real names are in strings.nut
foreach (name, def in perks)
{
	def.Name <- ::Const.Strings.PerkName[name];
}

::Legends.Perks.addPerkDefObjects(perks);
