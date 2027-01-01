// Magic Concepts compatibility
local copied = {
	// sellswords
	SsuSellsword = "Mercenary",
	SsuSellswordTank = "Mercenary",
	SsuSellswordPolearm = "Mercenary",
	SsuSellswordElite = "Mercenary",
	SsuSellswordveteran = "Mercenary",
	SsuSellswordveteranTank = "Mercenary",
	SsuSellswordveteranPolearm = "Mercenary",
	SsuSellswordSergeant = "Mercenary",
	SsuSellswordLieutenant = "Mercenary",
	SsuSellswordBanner = "Mercenary",
	SsuSellswordRanger = "MercenaryRanged",
	SsuSellswordveteranRanger = "MercenaryRanged",
	SsuMercenary = "Mercenary",

	// nobles and their guests
	SsuKnight = "Knight",
	SsuKnightGuest = "Knight",
	SsuKnightcommander = "Knight",
	SsuHonoraryknight = "Knight",
	SsuBaron = "Knight",
	SsuBaron02 = "Knight",
	SsuHedgeKnight = "HedgeKnight",
	SsuOathbringer = "Oathbringer",
	SsuPaladinGuest = "Oathbringer",
	SsuFootmanGuest = "Footman",
	SsuInfantry = "Footman",
	SsuBillmanGuest = "Billman",
	SsuArbalesterGuest = "Arbalester",
	SsuZweihanderGuest = "Greatsword",
	SsuSergeantGuest = "Sergeant",
	SsuStandardBearerGuest = "StandardBearer",
	SsuConscript = "Conscript",
	SsuGuardsman = "LegendNobleGuard",
	SsuGuardsmanPol = "LegendNobleGuard",
	SsuRetiredsoldier = "LegendManAtArms",
	SsuRetiredsoldierpol = "LegendManAtArms",
	SsuArquebusier = "Gunner",
	SsuSlayer = "BountyHunter",
	SsuLindwurmSlayer = "BountyHunter",

	// bandits and brigands
	SsuBanditFootman = "BanditRaider",
	SsuBanditBillman = "BanditRaider",
	SsuBanditZweihander = "BanditRaider",
	SsuBanditArbalester = "BanditMarksman",
	SsuBanditSergeant = "BanditLeader",
	SsuBanditleaderwolf = "BanditLeader",
	SsuBrigand = "BanditRaider",
	SsuBrigandVeteran = "BanditMarauder",
	SsuBrigandCaptain = "BanditLeader",

	// barbarians
	SsuBarbarianFootman = "BarbarianMarauder",
	SsuBarbarianBillman = "BarbarianMarauder",
	SsuBarbarianArbalester = "BarbarianMarauder",
	SsuBarbarianZweihander = "BarbarianMarauder",
	SsuBarbarianZerkerLow = "BarbarianMarauder",
	SsuOutlander = "BarbarianMarauder",
	SsuBarbarianSergeant = "BarbarianChampion",
	SsuBarbarianZerkerHigh = "BarbarianChampion",
	SsuBarbarianChampionhigh = "BarbarianChosen",
	SsuImmortal = "BarbarianChosen",
	SsuBarbarianKing = "BarbarianChosen",
	SsuBarbhunter = "BarbarianBeastmaster",

	// southerners
	SsuNomadFootman = "NomadOutlaw",
	SsuNomadBillman = "NomadOutlaw",
	SsuNomadZweihander = "NomadOutlaw",
	SsuNomadArbalester = "NomadArcher",
	SsuNomadSergeant = "NomadLeader",
	SsuNomadScavenger = "NomadCutthroat",
	SsuDesperado = "NomadOutlaw",
	SsuDesperadoLow = "NomadOutlaw",
	SsuDesperadoHigh = "NomadOutlaw",
	SsuDesperadoWeak = "NomadOutlaw",
	SsuHashshashin = "Assassin",
	SsuHashshashinLow = "Assassin",
	SsuHashshashinHigh = "Assassin",
	SsuSolemner = "DesertDevil",
	SsuManhunter = "Officer",
	SsuSlaveowner = "Officer",
	SsuWarden = "Officer",
	SsuAbjectfighter = "Slave",
	SsuAbjectgladiator = "Gladiator",
	SsuAbjectgladiator02 = "Gladiator",

	// other
	SsuNecromancer = "Necromancer",
};

// dryads copy the wildman entry but keep their own backgrounds
local dryads = {
	SsuDryadArcher = "ssu_dryad_archer_background",
	SsuDryadGrunt = "ssu_dryad_grunt_background",
	SsuDryadShaman = "ssu_dryad_shaman_background",
	SsuDryadTamer = "ssu_dryad_tamer_background",
	SsuDryadWarrior = "ssu_dryad_warrior_background",
	SsuDryadBoss = "ssu_dryad_warrior_background",
};

// greenskins become the vanilla or Legends type outright
::SSU.CharmedTypes <- {};
local remapped = {
	SsuOrcGrunt = "OrcYoung",
	SsuOrcVanguard = "OrcBerserker",
	SsuOrcPillager = "OrcWarrior",
	SsuOrcWarlock = "LegendOrcTyrant",
	SsuOrcPackleader = "LegendOrcElite",
	SsuGoblinwarrior = "GoblinFighter",
	SsuGoblinRider00 = "GoblinFighter",
	SsuGoblinRider01 = "GoblinWolfrider",
	SsuGoblinRider02 = "GoblinWolfrider",
	SsuGoblinRider03 = "GoblinWolfrider",
	SsuGoblinRider04 = "GoblinWolfrider",
};

local copyEntry = function( _ssu, _from, _background = null )
{
	if (!(_ssu in ::Const.EntityType) || !(_from in ::Const.EntityType))
		return;

	local data = ::Const.CharmedUnits.getData(::Const.EntityType[_from]);
	if (data == null || data.len() == 0)
	{
		::logWarning("SSU: no Magic Concepts charm entry for " + _from + ", " + _ssu + " can not be charmed");
		return;
	}

	local entry = ::nggh_deepCopy(data);
	if ("Type" in entry)
		delete entry.Type;
	if (_background != null)
		entry.Background <- _background;

	::Const.CharmedUnits.addDefaultEntry(::Const.EntityType[_ssu], entry);
}

foreach (ssu, from in copied)
	copyEntry(ssu, from);

foreach (ssu, background in dryads)
	copyEntry(ssu, "Wildman", background);

// units whose Legends counterpart no longer exists keep their own entry
local own = {
	SsuSquire = "Squire",
	SsuSquireLow = "Squire",
	SsuSquireNormal = "Squire",
	SsuSquireFencer = "Squire",
	SsuSquireGuest = "Squire",
	SsuBarbblacksmith = "Blacksmith",
};
local ownEntries = {
	Squire = {
		StatMod = { Hitpoints = [-30, -10], Bravery = [-25, -15], Stamina = [0, 0], MeleeSkill = [-20, -15], RangedSkill = [0, 0], MeleeDefense = [-15, -10], RangedDefense = [-10, -5], Initiative = [-20, -20] },
		Perks = ["LegendBackToBasics"],
		Requirements = ["NggHCharmWords"],
		Background = "squire_background",
		Difficulty = 21,
	},
	Blacksmith = {
		StatMod = { Hitpoints = [-20, -10], Bravery = [-5, 0], Stamina = [-40, -25], MeleeSkill = [-20, -10], RangedSkill = [10, 10], MeleeDefense = [-10, -10], RangedDefense = [-10, -5], Initiative = [-5, 0] },
		Perks = ["LegendSpecialistBlacksmith"],
		Background = "legend_blacksmith_background",
		Difficulty = 0,
	},
};

foreach (ssu, entry in own)
{
	if (ssu in ::Const.EntityType)
		::Const.CharmedUnits.addDefaultEntry(::Const.EntityType[ssu], ::nggh_deepCopy(ownEntries[entry]));
}

foreach (ssu, to in remapped)
{
	if ((ssu in ::Const.EntityType) && (to in ::Const.EntityType))
		::SSU.CharmedTypes[::Const.EntityType[ssu]] <- ::Const.EntityType[to];
}

local typeToInfo = ::Const.CharmedUtilities.TypeToInfo;
::Const.CharmedUtilities.TypeToInfo = function( _entity, _returnViable = false )
{
	local type = _entity.getType();
	if (!(type in ::SSU.CharmedTypes))
		return typeToInfo.call(this, _entity, _returnViable);

	type = ::SSU.CharmedTypes[type];

	if (_returnViable)
		return ::Const.CharmedUnits.getRequirements(type, _entity.getFlags().has("human"));

	local ret = {
		Type = type,
		Entity = _entity
	};
	::Const.CharmedUnits.addBasicData(ret, _entity);
	return ret;
}
