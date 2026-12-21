local perks = {
	SsuBackswing = {},
	SsuHackSpm = {},
	SsuFob = {},
	SsuSpecialMeleedefense = {},
	SsuGuardian = {},
	SsuFurinkazan = {},
	SsuGrandslam = {},
	SsuArmorMasteryCloth = {},
	SsuArmorMasteryLight = {},
	SsuArmorMasteryMedium = {},
	SsuArmorMasteryHeavy = {},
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
	SsuBruiser = {},
	SsuTrumpcard = {},
	SsuBlock = {},
	SsuDiscipline = {},
	SsuRavager = {},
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
	SsuMasteryFirearm = {},
	SsuBoxstep = {},
	SsuZornhau = {},
	SsuAblauffen = {}
};

// Legends would name them after the table key but I put the actual names in strings.nut
foreach (name, def in perks)
{
	def.Name <- ::Const.Strings.PerkName[name];
}

::Legends.Perks.addPerkDefObjects(perks);
