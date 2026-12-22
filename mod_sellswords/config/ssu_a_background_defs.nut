::SSU.BackgroundDefs <- {
	SsuDryadArcher = {
		Name = ::SSU.Strings.ssu_dryad_archer_background.Name,
		Icon = "ui/backgrounds/ssu_dryad_archer_background.png"
	},
	SsuDryadAvatar = {
		Name = ::SSU.Strings.ssu_dryad_avatar_background.Name,
		Icon = "ui/backgrounds/ssu_dryad_avatar_background.png"
	},
	SsuDryadGrunt = {
		Name = ::SSU.Strings.ssu_dryad_grunt_background.Name,
		Icon = "ui/backgrounds/ssu_dryad_background.png"
	},
	SsuDryadShaman = {
		Name = ::SSU.Strings.ssu_dryad_shaman_background.Name,
		Icon = "ui/backgrounds/ssu_dryad_shaman_background.png"
	},
	SsuDryadTamer = {
		Name = ::SSU.Strings.ssu_dryad_tamer_background.Name,
		Icon = "ui/backgrounds/ssu_dryad_tamer_background.png"
	},
	SsuDryadWarrior = {
		Name = ::SSU.Strings.ssu_dryad_warrior_background.Name,
		Icon = "ui/backgrounds/ssu_dryad_warrior_background.png"
	},
	SsuNecroAncientAuxiliary = {
		ID = "background.ssu_necro_skeleton",
		Script = "scripts/skills/backgrounds/ssu_necro_ancient_auxiliary",
		Name = ::SSU.Strings.ssu_necro_ancient_auxiliary.Name,
		Icon = "ui/backgrounds/ssu_background_ancient_auxiliary.png"
	},
	SsuNecroAncientHonourGuard = {
		ID = "background.ssu_necro_skeleton",
		Script = "scripts/skills/backgrounds/ssu_necro_ancient_honour_guard",
		Name = ::SSU.Strings.ssu_necro_ancient_honour_guard.Name,
		Icon = "ui/backgrounds/ssu_background_ancient_honour_guard.png",
		HiringCost = 1000
	},
	SsuNecroAncientLegionary = {
		ID = "background.ssu_necro_skeleton",
		Script = "scripts/skills/backgrounds/ssu_necro_ancient_legionary",
		Name = ::SSU.Strings.ssu_necro_ancient_legionary.Name,
		Icon = "ui/backgrounds/ssu_background_ancient_legionary.png",
		HiringCost = 500
	},
	SsuNecroBanshee = {
		Script = "scripts/skills/backgrounds/ssu_necro_banshee",
		Name = ::SSU.Strings.ssu_necro_banshee.Name,
		Icon = "ui/backgrounds/ssu_background_banshee.png",
		HiringCost = 4000
	},
	SsuNecroEmbalmbedPriest = {
		ID = "background.ssu_necro_mummy",
		Script = "scripts/skills/backgrounds/ssu_necro_embalmbed_priest",
		Name = ::SSU.Strings.ssu_necro_embalmbed_priest.Name,
		Icon = "ui/backgrounds/ssu_background_embalmbed_priest.png",
		HiringCost = 1000
	},
	SsuNecroEmbalmbedSlave = {
		ID = "background.ssu_necro_mummy",
		Script = "scripts/skills/backgrounds/ssu_necro_embalmbed_slave",
		Name = ::SSU.Strings.ssu_necro_embalmbed_slave.Name,
		Icon = "ui/backgrounds/ssu_background_embalmbed_slave.png"
	},
	SsuNecroEmbalmbedSoldier = {
		ID = "background.ssu_necro_mummy",
		Script = "scripts/skills/backgrounds/ssu_necro_embalmbed_soldier",
		Name = ::SSU.Strings.ssu_necro_embalmbed_soldier.Name,
		Icon = "ui/backgrounds/ssu_background_embalmbed_soldier.png",
		HiringCost = 500
	},
	SsuNecroFallenHero = {
		ID = "background.ssu_necro_zombie",
		Script = "scripts/skills/backgrounds/ssu_necro_fallen_hero",
		Name = ::SSU.Strings.ssu_necro_fallen_hero.Name,
		Icon = "ui/backgrounds/ssu_background_fallen_hero.png",
		HiringCost = 1000
	},
	SsuNecroGhost = {
		Script = "scripts/skills/backgrounds/ssu_necro_ghost",
		Name = ::SSU.Strings.ssu_necro_ghost.Name,
		Icon = "ui/backgrounds/ssu_background_ghost.png",
		HiringCost = 2500
	},
	SsuNecroLorekeeper = {
		Script = "scripts/skills/backgrounds/ssu_necro_lorekeeper",
		Name = ::SSU.Strings.ssu_necro_lorekeeper.Name,
		Icon = "ui/backgrounds/ssu_necro_background_lorekeeper.png"
	},
	SsuNecroNecrosavant = {
		ID = "background.ssu_necro_vampire",
		Script = "scripts/skills/backgrounds/ssu_necro_necrosavant",
		Name = ::SSU.Strings.ssu_necro_necrosavant.Name,
		Icon = "ui/backgrounds/ssu_background_vampire.png",
		HiringCost = 1000,
		DailyCost = 20
	},
	SsuNecroSkeledog = {
		ID = "background.ssu_necro_demon_hound",
		Script = "scripts/skills/backgrounds/ssu_necro_skeledog",
		Name = ::SSU.Strings.ssu_necro_skeledog.Name,
		Icon = "ui/backgrounds/ssu_background_skeledog.png",
		HiringCost = 3500
	},
	SsuNecroZombie = {
		Script = "scripts/skills/backgrounds/ssu_necro_zombie",
		Name = ::SSU.Strings.ssu_necro_zombie.Name,
		Icon = "ui/backgrounds/background_zombie.png"
	},
	SsuSellsword = {
		Name = ::SSU.Strings.ssu_sellsword_background.Name,
		Icon = "ui/backgrounds/ssu_veteran_sellsword_background.png",
		HiringCost = 100,
		DailyCost = 30
	},
	SsuTheBlade = {
		Name = ::SSU.Strings.ssu_the_blade_background.Name,
		Icon = "ui/backgrounds/ssu_the_blade.png"
	}
};

::Legends.Backgrounds.addBackgroundDefObjects(::SSU.BackgroundDefs);

foreach (name, _ in ::SSU.BackgroundDefs)
{
	::Legends.BackgroundModifiers[name] <- {};
	::Legends.BackgroundsStats[name] <- {
		Hitpoints = [0, 0],
		Bravery = [0, 0],
		Stamina = [0, 0],
		MeleeSkill = [0, 0],
		RangedSkill = [0, 0],
		MeleeDefense = [0, 0],
		RangedDefense = [0, 0],
		Initiative = [0, 0]
	};
}
