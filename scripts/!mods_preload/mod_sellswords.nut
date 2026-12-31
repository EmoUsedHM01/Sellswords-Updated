::SSU <- {
	ID = "mod_sellswords",
	Name = "Sellswords Updated",
	Version = "9.1.10",
	EnableEnemySS = true,
	KeepSpawningEnemySS = false,
	SellswordStrengthMultiplier = 100,
	EnableHostileSequences = true,
	SellswordsPerk = "Student",
	AllLootDrops = false,
	DualWieldVisuals = true,
	AutoLevel = false,
	LevelUpPicks = 3,
	FatigueRecoveryRework = true
};

// the old name of the table, kept so other mods that use it keep working
::Mod_Sellswords <- ::SSU;

::SSU.HooksMod <- ::Hooks.register(::SSU.ID, ::SSU.Version, ::SSU.Name);

::SSU.HooksMod.require("mod_msu >= 1.9.0", "mod_modern_hooks >= 0.5.4", "mod_legends >= 20.0.9");
::SSU.HooksMod.conflictWith("mod_ROTU", "mod_fantasybro", "modMoreArrows", "mod_background_perks", "matchlocks_updated");

::SSU.HooksMod.queue(">mod_msu", ">mod_legends", ">mod_breditor", ">mod_nggh_magic_concept", "<mod_ACU", "<mod_world_editor_legends", function()
{
	::SSU.Mod <- ::MSU.Class.Mod(::SSU.ID, ::SSU.Version, ::SSU.Name);
	::SSU.Mod.Registry.addModSource(::MSU.System.Registry.ModSourceDomain.GitHub, "https://github.com/EmoUsedHM01/Sellswords-Updated");
	::SSU.Mod.Registry.setUpdateSource(::MSU.System.Registry.ModSourceDomain.GitHub);

	// the texts are loaded first, the settings below read their names and descriptions from them
	::include("mod_sellswords/strings.nut");

	// MSU config page
	local page = ::SSU.Mod.ModSettings.addPage("General");
	local settingSellswordsEnable = page.addEnumSetting(
		"SellswordsSpawn",
		"Enabled until destroyed",
		["Enabled", "Enabled until destroyed", "Disabled"],
		::SSU.Strings.mod_sellswords.SellswordsSpawn.Name,
		::SSU.Strings.mod_sellswords.SellswordsSpawn.Description
	);
	local settingSellswordStrengthMultiplier = page.addRangeSetting(
		"SellswordStrengthMultiplier",
		100, 10, 300, 10.0,
		::SSU.Strings.mod_sellswords.SellswordStrengthMultiplier.Name,
		::SSU.Strings.mod_sellswords.SellswordStrengthMultiplier.Description
	);
	page.addDivider("divider_sequences");
	local settingEnableHostileSequences = page.addBooleanSetting(
		"EnableHostileSequences",
		true,
		::SSU.Strings.mod_sellswords.EnableHostileSequences.Name,
		::SSU.Strings.mod_sellswords.EnableHostileSequences.Description
	);
	page.addDivider("divider_perks");
	local settingSellswordsPerk = page.addEnumSetting(
		"SellswordsPerk",
		"Student",
		["Back to Basics", "Backstabber", "Berserker", "Dodge", "Fortified Mind", "Freedom of Movement", "Mind Over Body", "Near Death Experience", "Nine Lives", "Pathfinder", "Quick Hands", "Steel Brow", "Student", "Tactical Maneuvers", "Underdog"],
		::SSU.Strings.mod_sellswords.SellswordsPerk.Name,
		::SSU.Strings.mod_sellswords.SellswordsPerk.Description
	);
	page.addDivider("divider_loot");
	local settingAllLootDrops = page.addBooleanSetting(
		"AllLootDrops",
		false,
		::SSU.Strings.mod_sellswords.AllLootDrops.Name,
		::SSU.Strings.mod_sellswords.AllLootDrops.Description
	);
	page.addDivider("divider_visuals");
	local settingDualWieldVisuals = page.addBooleanSetting(
		"DualWieldVisuals",
		true,
		::SSU.Strings.mod_sellswords.DualWieldVisuals.Name,
		::SSU.Strings.mod_sellswords.DualWieldVisuals.Description
	);
	page.addDivider("divider_levels");
	local settingAutoLevel = page.addBooleanSetting(
		"AutoLevel",
		false,
		::SSU.Strings.mod_sellswords.AutoLevel.Name,
		::SSU.Strings.mod_sellswords.AutoLevel.Description
	);
	local settingLevelUpPicks = page.addRangeSetting(
		"LevelUpPicks",
		3, 1, 8, 1.0,
		::SSU.Strings.mod_sellswords.LevelUpPicks.Name,
		::SSU.Strings.mod_sellswords.LevelUpPicks.Description
	);
	page.addDivider("divider_fatigue");
	local settingFatigueRecoveryRework = page.addBooleanSetting(
		"FatigueRecoveryRework",
		true,
		::SSU.Strings.mod_sellswords.FatigueRecoveryRework.Name,
		::SSU.Strings.mod_sellswords.FatigueRecoveryRework.Description
	);

	// Settings for that config 
	settingSellswordsEnable.addCallback(function(_value) {
		if (_value == "Disabled") {
			::SSU.EnableEnemySS = false;
			::SSU.KeepSpawningEnemySS = false;
		} else if (_value == "Enabled") {
			::SSU.EnableEnemySS = true;
			::SSU.KeepSpawningEnemySS = true;
		} else {
			::SSU.EnableEnemySS = true;
			::SSU.KeepSpawningEnemySS = false;
		}
	});
	settingSellswordStrengthMultiplier.addCallback(function(_value) { ::SSU.SellswordStrengthMultiplier = _value; });
	settingEnableHostileSequences.addCallback(function(_value) { ::SSU.EnableHostileSequences = _value; });
	settingSellswordsPerk.addCallback(function(_value) { ::SSU.SellswordsPerk = _value; });
	settingAllLootDrops.addCallback(function(_value) { ::SSU.AllLootDrops = _value; });
	settingAutoLevel.addCallback(function(_value) { ::SSU.AutoLevel = _value; });
	settingLevelUpPicks.addCallback(function(_value) { ::SSU.LevelUpPicks = _value; });
	settingFatigueRecoveryRework.addCallback(function(_value) { ::SSU.FatigueRecoveryRework = _value; });
	settingDualWieldVisuals.addCallback(function(_value) {
		::SSU.DualWieldVisuals = _value;

		if (!::MSU.Utils.hasState("world_state"))
			return;

		foreach (bro in ::World.getPlayerRoster().getAll())
		{
			if (bro.hasSprite("shield_icon") && ::Legends.Weapons.isDualWielding(bro))
				bro.flipOffhandSprite();
		}
	});

	if (!("Is_AC_Exist" in this.getroottable())) ::Is_AC_Exist <- ::mods_getRegisteredMod("mod_ACU") != null;
	if (!("Is_MC_Exist" in this.getroottable())) ::Is_MC_Exist <- ::Hooks.hasMod("mod_nggh_magic_concept");
	if (!("Is_BR_Exist" in this.getroottable())) ::Is_BR_Exist <- ::IO.enumerateFiles("scripts/ui/screens/world/").find("scripts/ui/screens/world/world_breditor_screen") != null;

	::Hooks.registerLateJS("ui/mods/mod_sellswords/ssu_auto_level.js");

	::include("mod_sellswords/load.nut");
}, ::Hooks.QueueBucket.Normal);

::SSU.HooksMod.queue(">mod_nggh_magic_concept", function()
{
	if (!::Is_MC_Exist)
		return;

	foreach (file in ::IO.enumerateFiles("mod_sellswords/hooks_mc"))
		::include(file);
}, ::Hooks.QueueBucket.AfterHooks);
