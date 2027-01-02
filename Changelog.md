# Sellswords Updated Changelog

## 9.2.0

- Possession is now Extended Control
  - `mod_sellswords/config/ssu_z_background_perks.nut`
  - `mod_sellswords/config/ssu_z_cabal_perk_trees.nut`
  - `scripts/scenarios/world/ssu_necro_lorekeeper_scenario.nut`

- Miasma was removed in Legends 20.1, Corpse Explosion takes its place
  - `mod_sellswords/config/ssu_z_background_perks.nut`
  - `mod_sellswords/config/ssu_z_cabal_perk_trees.nut`
  - `mod_sellswords/hooks/skills/actives/legend_miasma_skill.nut` (removed)
  - `mod_sellswords/strings.nut`
  - `scripts/skills/backgrounds/ssu_necro_lorekeeper.nut`

- Violent Decomposition was removed in Legends 20.1, Corpse Explosion takes its place
  - `mod_sellswords/config/ssu_z_cabal_perk_trees.nut`

- Extended Aura was removed in Legends 20.1
  - `mod_sellswords/config/ssu_z_cabal_perk_trees.nut`

- SSU's summon perks are now added to the Flesh Shaping tree (was Zombie) and the Embalmed Priest uses the Dread Touch tree (was Sorcery)
  - `mod_sellswords/config/ssu_necro_perk_trees.nut`
  - `scripts/skills/backgrounds/ssu_necro_embalmbed_priest.nut`
  - `scripts/skills/backgrounds/ssu_necro_lorekeeper.nut`

- Living recruits of the Lorekeeper origin no longer get Withering Aura (removed in Legends 20.1)
  - `scripts/scenarios/world/ssu_necro_lorekeeper_scenario.nut`

- Updated for the Legends 20.1 renames of the Necromancer commander background, the Necromancer origin and the dynamic troop builder
  - `mod_sellswords/config/ssu_z_background_perks.nut`
  - `mod_sellswords/hooks/entity/world/location.nut`
  - `mod_sellswords/hooks/scenarios/ssu_necro_alchemy.nut`

- Pistols are dual wieldable again through the new Legends 20.1 dual wield check
  - `mod_sellswords/hooks/items/item_container.nut`
  - `scripts/ai/tactical/behaviors/ssu_ai_equip_offhand.nut`

- The Zombie and Skeleton potions no longer look for the Withering Aura and Deathly Spectre traits (removed in Legends 20.1)
  - `scripts/items/misc/ssu_necro_skeleton_potion.nut`
  - `scripts/items/misc/ssu_necro_zombie_potion.nut`

- The Purge Infection contract moved to Legends
  - `mod_sellswords/config/ssu_factions.nut`
  - `mod_sellswords/strings.nut`
  - `scripts/contracts/contracts/ssu_purge_infection_contract.nut`
  - `scripts/factions/contracts/ssu_purge_infection_action.nut`

- Removed the dead scripts and save conversions kept for older saves
  - `mod_sellswords/config/ssu_legacy_items.nut`
  - `mod_sellswords/hooks/items/item_container.nut`
  - `mod_sellswords/hooks/items/stash_container.nut`
  - `scripts/items/weapons/special/`
  - `scripts/skills/effects/ssu_consecrated_effect.nut`

- The Hyena Helm moved to Legends
  - `gfx/ui/items/legend_helmets/ssu_inventory_hyena_helm_01.png`
  - `mod_sellswords/config/ssu_z_blueprint_defs.nut`
  - `mod_sellswords/hooks/items/legend_armor/legend_helmet_upgrade.nut`
  - `mod_sellswords/strings.nut`
  - `scripts/crafting/blueprints/ssu_hyena_helmet_layered_blueprint.nut`
  - `scripts/items/legend_helmets/vanity/ssu_hyena_helm.nut`
  - `unpacked_brushes/ssu_equipment/`

- Moved the Skin Ghoul armor hook to follow the script
  - `mod_sellswords/hooks/items/legend_armor/named/legend_skin_armor.nut`

- The Sellsword Tower loot uses the new Legends 20.1 outfit names for the Mountain Armor and Mountain Helmet
  - `scripts/entity/world/locations/ssu_ss_camp_location.nut`

- Updated the armor outfits for the named layer scripts Legends 20.1 renamed or moved
  - `mod_sellswords/config/ssu_armors.nut`

- Removed the SSU peasant Blacksmith, Butcher and Minstrel along with the Legends peasant enemies, bandit and militia parties now bring the Legends Minstrel instead
  - `scripts/entity/tactical/humans/ssu_peasantblacksmith.nut`
  - `scripts/entity/tactical/humans/ssu_peasantbutcher.nut`
  - `scripts/entity/tactical/humans/ssu_peasantminstrel.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_*.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_monk.nut`
  - `mod_sellswords/config/ssu_a_global.nut`
  - `mod_sellswords/config/ssu_a_spawn_troops.nut`
  - `mod_sellswords/config/ssu_spawnlist_bandits.nut`
  - `mod_sellswords/config/ssu_z_spawnlist_units.nut`
  - `mod_sellswords/config/ssu_z_spawnlist_enhanced_units.nut`
  - `mod_sellswords/hooks/config/z_legends_fav_enemies.nut`
  - `mod_sellswords/hooks_mc/charmed_units.nut`
  - `mod_sellswords/strings.nut`

- Embalmed player units use the new Legends sprites
  - `scripts/entity/tactical/ssu_necro_undead_player.nut`

- Fixed the Dryad Grunt and Embalmed Slave having the Organised perk group (Legends removed it)
  - `scripts/skills/backgrounds/ssu_dryad_grunt_background.nut`
  - `scripts/skills/backgrounds/ssu_necro_embalmbed_slave.nut`

- The undead player entities use the backgrounds they are given in `setStartValuesEx` when those belong to their kind
  - `scripts/entity/tactical/ssu_necro_undead_player.nut`
  - `scripts/entity/tactical/ssu_necro_ghost_player.nut`
  - `scripts/entity/tactical/ssu_necro_boss_undead_player.nut`

- Fixed Geist and Demon Hound player units erroring when their appearance is set
  - `scripts/entity/tactical/ssu_necro_ghost_player.nut`


-----------------------------------------------------------------------------------------------------

## 9.1.10

- A pending Assistance attack is now dropped as soon as its target is dead or dying
  - `scripts/skills/effects/ssu_assistance_effect.nut`

- Fixed the follow-up attack of Unpredictible Attacker
  - `scripts/skills/perks/perk_ssu_special_meleeskill.nut`


-----------------------------------------------------------------------------------------------------

## 9.1.9

- Fixed an incorrect icon call for Kriegsgeist
  - `scripts\events\events\ssu_necro_kriegsgeist_castle_enter_event.nut`


-----------------------------------------------------------------------------------------------------

## 9.1.8

- Fixed old saves needing to convert their pre-existing legendary weps
  - `scripts/items/weapons/special/*`
  - `mod_sellswords/config/ssu_legacy_items.nut`
  - `mod_sellswords/hooks/items/item_container.nut`
  - `mod_sellswords/hooks/items/stash_container.nut`


-----------------------------------------------------------------------------------------------------

## 9.1.7

- Audacious Charge is now only blocked by Zones of Control (instead of enemies just existing)
  - `scripts/skills/actives/ssu_charge.nut`

- Fixed an error when Freedom of Movement slips free of a net, web, or roots as they are applied
  - `mod_sellswords/hooks/skills/perks/perk_legend_freedom_of_movement.nut`

- Removed Nimble/Lithe from Brigand Pirates (they were too strong)
  - `scripts\entity\tactical\enemies\ssu_brigand.nut`

- Fixed the War Axe, Dryad Spear, Orc Spear, and Orc Infantry Axe having no ammo for their backup throwing skills
  - `scripts/items/weapons/barbarians/ssu_war_axe.nut`
  - `scripts/items/weapons/dryad/ssu_dryad_spear.nut`
  - `scripts/items/weapons/greenskins/ssu_orc_spear.nut`
  - `scripts/items/weapons/named/ssu_named_orc_axe_infantry.nut`

- Fixed an enemy turning invisible when an Assistance attack hit it while it was still being knocked back
  - `scripts/skills/effects/ssu_assistance_effect.nut`

- Added Higgarian Steel weapons (from the books, idk if you fellas have read them but they are excellent)
  - `scripts/items/weapons/higgarian/*`
  - `scripts/skills/effects/ssu_higgarian_weapon_effect.nut`
  - `mod_sellswords/config/ssu_a_skill_defs.nut`
  - `mod_sellswords/config/ssu_higgarian.nut`
  - `mod_sellswords/hooks/entity/tactical/z_higgarian_minibosses.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/weaponsmith_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/weaponsmith_oriental_building.nut`
  - `mod_sellswords/strings.nut`
  - `unpacked_brushes/ssu_weapons/metadata.xml`


-----------------------------------------------------------------------------------------------------

## 9.1.6

- Fixed Orc units sometimes wearing their helmets backwards
  - `scripts/entity/tactical/enemies/ssu_orc_grunt.nut`
  - `scripts/entity/tactical/enemies/ssu_orc_packleader.nut`
  - `scripts/entity/tactical/enemies/ssu_orc_pillager.nut`

- Merged SSU Consecrated effect into the Legends one
  - `mod_sellswords/hooks/skills/effects/legend_consecrated_effect.nut`
  - `mod_sellswords/hooks/config/tactical_entity_common.nut`
  - `mod_sellswords/config/ssu_a_skill_defs.nut`
  - `mod_sellswords/strings.nut`
  - `scripts/skills/effects/ssu_consecrated_effect.nut`

- Fixed a crash when the Kriegsgeist was killed by a second hit before its teleport went off
  - `scripts/skills/racial/ssu_necro_ghost_knight_boss_racial.nut`

- Fixed an error when an event creates a Hedge Knight or Bandit Leader outside of battle
  - `mod_sellswords/hooks/entity/tactical/humans/hedge_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/bandit_leader.nut`


-----------------------------------------------------------------------------------------------------

## 9.1.5

- Trump Card now distracts the target before the attack is rolled instead of after it
  - `scripts/skills/perks/perk_ssu_trumpcard.nut`
  - `mod_sellswords/strings.nut`

- Fixed hostile sellswords throwing errors when the town they go to be hired at has no owner (submods)
  - `mod_sellswords/hooks/ai/world/orders/mercenary_order.nut`

- Updated Portable Net height difference
 - `scripts\skills\actives\ssu_throw_net_free.nut`

- Fixed the Handgonne tooltips listing Line Them Up as one of their skills
  - `mod_sellswords/hooks/skills/actives/legend_line_them_up_skill.nut`

- Bruiser, The Ace of Aces and Total Cover now show as status effects with the values they currently give
  - `scripts/skills/perks/perk_ssu_bruiser.nut`
  - `scripts/skills/perks/perk_ssu_special_rangedskill.nut`
  - `scripts/skills/perks/perk_ssu_special_meleedefense.nut`
  - `mod_sellswords/strings.nut`

- Bruiser now grants +1% Armor damage and +5% Fatigue damage for every 3 points of maximum damage instead of +1% and +6% for every 2
  - `scripts/skills/perks/perk_ssu_bruiser.nut`
  - `mod_sellswords/strings.nut`


-----------------------------------------------------------------------------------------------------

## 9.1.4

- Fixed Furinkazan not halving the Fatigue cost of its skills
  - `scripts/skills/perks/perk_ssu_furinkazan.nut`


-----------------------------------------------------------------------------------------------------

## 9.1.3

- Forgot to give The Blade a background perk
  - `mod_sellswords\config\ssu_z_background_perks.nut`

- Sellswords origin changes. Everyone now has the Greedy trait instead of 20% higher wages and the starting three are no longer Avatars
  - `scripts/scenarios/world/ssu_sellswords_scenario.nut`
  - `mod_sellswords/strings.nut`

- Huge affects dual-wielding
  - `mod_sellswords/hooks/skills/effects/legend_dual_wielding_effect.nut`
  - `mod_sellswords/hooks/skills/traits/huge_trait.nut`
  - `mod_sellswords/strings.nut`


-----------------------------------------------------------------------------------------------------

## 9.1.2

- Fixed an oversight with the new Legends registration
  - `mod_sellswords/config/ssu_a_background_defs.nut`
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`


-----------------------------------------------------------------------------------------------------

## 9.1.1

- SSU backgrounds are now registered with Legends and created through `::Legends.*` instead of script names
  - `mod_sellswords/config/ssu_a_background_defs.nut`
  - `mod_sellswords/config/ssu_necro_consts.nut`
  - `mod_sellswords/hook_helper.nut`
  - `scripts/skills/backgrounds/*.nut`
  - `scripts/entity/tactical/ssu_necro_*_player.nut`
  - scenario and event files that create recruits

- SSU skills are now registered with Legends and created through `::Legends.*` instead of script names and IDs
  - `mod_sellswords/config/ssu_a_skill_defs.nut`
  - every file that granted, checked or removed an SSU skill

- Fixed Zornhau and Box Step breaking the character screen outside of battle
  - `scripts/skills/perks/perk_ssu_zornhau.nut`
  - `scripts/skills/perks/perk_ssu_boxstep.nut`

- Fixed the helmet layer Initiative hook failing to load now that Legends helmet layers have their own `onUpdateProperties`
  - `mod_sellswords/hooks/items/legend_armor/legend_helmet_upgrade.nut`


-----------------------------------------------------------------------------------------------------

## 9.1.0

- The global table is now `::SSU`, `::Mod_Sellswords` still points at it for other mods
  - every script under `mod_sellswords/` and `scripts/`

- Changed the mechanics behind the roster for the hostile Sellsword company
  - `mod_sellswords/hooks/entity/world/entity_manager.nut`

- Updated the spawnlist for the Sellsword Tower location
  - `mod_sellswords/hooks/entity/world/entity_manager.nut`
  - `scripts/entity/world/locations/ssu_ss_camp_location.nut`

- Emblem of Valor, Rally the Troops, Hold the Line, Incoming, Push Forward, and Coordinated Volleys now affect all allies
  - `mod_sellswords/hook_helper.nut`
  - `scripts/skills/actives/ssu_banner_wave.nut`
  - `mod_sellswords/hooks/skills/actives/rally_the_troops.nut`
  - `mod_sellswords/hooks/skills/actives/legend_hold_the_line_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_incoming_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_push_forward_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_coordinated_volleys_skill.nut`
  - `mod_sellswords/hooks/skills/legend_commander_abstract_effect.nut`

- Removed the SSU changes to Armor Piercing and Broad Head arrows and bolts (I rebalanced Legends ones)
  - `mod_sellswords/hooks/items/ammo/legend_armor_piercing_arrows.nut` (deleted)
  - `mod_sellswords/hooks/items/ammo/legend_armor_piercing_bolts.nut` (deleted)
  - `mod_sellswords/hooks/items/ammo/legend_broad_head_arrows.nut` (deleted)
  - `mod_sellswords/hooks/items/ammo/legend_broad_head_bolts.nut` (deleted)
  - `mod_sellswords/hooks/items/ammo/legend_large_armor_piercing_arrows.nut` (deleted)
  - `mod_sellswords/hooks/items/ammo/legend_large_armor_piercing_bolts.nut` (deleted)
  - `mod_sellswords/hooks/items/ammo/legend_large_broad_head_arrows.nut` (deleted)
  - `mod_sellswords/hooks/items/ammo/legend_large_broad_head_bolts.nut` (deleted)
  - `mod_sellswords/strings.nut`

- Updated the perk icons
  - `mod_sellswords/config/ssu_y_perk_defs.nut`
  - `scripts/skills/effects/ssu_meleeskill_effect.nut`
  - `scripts/skills/perks/perk_ssu_blockmaster.nut`
  - `scripts/skills/perks/perk_ssu_blocknormal.nut`
  - `scripts/skills/perks/perk_ssu_blockskilled.nut`
  - `scripts/skills/perks/perk_ssu_bravery.nut`
  - `scripts/skills/perks/perk_ssu_hitpoints.nut`
  - `scripts/skills/perks/perk_ssu_initiative.nut`
  - `scripts/skills/perks/perk_ssu_meleeskill.nut`
  - `scripts/skills/perks/perk_ssu_rangeddefense.nut`
  - `scripts/skills/perks/perk_ssu_rangedskill.nut`
  - `scripts/skills/perks/perk_ssu_stamina.nut`

- Renamed the Matchlock scripts and IDs to Arquebus
  - `scripts/items/weapons/ssu_matchlock.nut` -> `scripts/items/weapons/ssu_arquebus.nut`
  - `scripts/items/weapons/named/ssu_named_matchlock.nut` -> `scripts/items/weapons/named/ssu_named_arquebus.nut`
  - `mod_sellswords/config/ssu_firearms.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/alchemist_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/weaponsmith_building.nut`
  - `mod_sellswords/strings.nut`
  - `scripts/entity/tactical/humans/ssu_arquebusier.nut`

- Renamed the Rifleman and his cap to Arquebusier
  - `scripts/entity/tactical/humans/ssu_rifleman.nut` -> `scripts/entity/tactical/humans/ssu_arquebusier.nut`
  - `scripts/items/legend_helmets/vanity/ssu_riflemans_cap.nut` -> `scripts/items/legend_helmets/vanity/ssu_arquebusiers_cap.nut`
  - `mod_sellswords/config/ssu_a_spawn_troops.nut`

- Removed the SSU Reach Advantage perk and its effect, the Legends one is used instead
  - `scripts/skills/perks/perk_ssu_reachadvantage.nut` (deleted)
  - `scripts/skills/effects/ssu_reachadvantage_effect.nut` (deleted)
  - `mod_sellswords/config/ssu_y_perk_defs.nut`
  - `mod_sellswords/hooks/entity/tactical/actor.nut`
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`
  - `mod_sellswords/strings.nut`

- Removed the Navigator perk and its Guided Steps effect
  - `scripts/skills/perks/perk_ssu_navigator.nut` (deleted)
  - `scripts/skills/effects/ssu_steps_guided_temp.nut` (deleted)
  - `gfx/ui/perks/ssu_navigator.png` (deleted)
  - `gfx/ui/perks/ssu_navigator_bw.png` (deleted)
  - `mod_sellswords/config/ssu_y_perk_defs.nut`
  - `mod_sellswords/strings.nut`

- Removed the old knight faction helmet items and the female knight helmet item, the layered sets replaced them
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_enclave_armet.nut` (deleted)
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_enclave_great_bascinet.nut` (deleted)
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_enclave_great_helm.nut` (deleted)
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_enclave_great_helm_late.nut` (deleted)
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_enclave_venitian_bascinet.nut` (deleted)
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_frogmouth_faceplate.nut` (deleted)
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_armet.nut` (deleted)
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_armet_heavy.nut` (deleted)
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_faceplate_01.nut` (deleted)
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_faceplate_02.nut` (deleted)
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_faceplate_heavy_01.nut` (deleted)
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_faceplate_heavy_02.nut` (deleted)
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_frogmouth.nut` (deleted)
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_frogmouth_heavy.nut` (deleted)
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_heavy.nut` (deleted)
  - `scripts/items/legend_helmets/helmets/ssu_femaleknight_helmet.nut` (deleted)
  - `mod_sellswords/strings.nut`

- Removed the orc helmet items and their unused sprites
  - `scripts/items/helmets/ssu_helmet_orc_bear_head_helm.nut` (deleted)
  - `scripts/items/helmets/ssu_helmet_orc_bone_helm.nut` (deleted)
  - `scripts/items/helmets/ssu_helmet_orc_faceplate_helm.nut` (deleted)
  - `scripts/items/helmets/ssu_helmet_orc_packleader_heavy_helm.nut` (deleted)
  - `scripts/items/helmets/ssu_helmet_orc_packleader_medium_helm.nut` (deleted)
  - `scripts/items/legend_helmets/helm/ssu_helmet_orc_bear_head_helm.nut` (deleted)
  - `scripts/items/legend_helmets/helm/ssu_helmet_orc_bone_helm.nut` (deleted)
  - `scripts/items/legend_helmets/helm/ssu_helmet_orc_faceplate_helm.nut` (deleted)
  - `scripts/items/legend_helmets/helm/ssu_helmet_orc_packleader_heavy_helm.nut` (deleted)
  - `scripts/items/legend_helmets/helm/ssu_helmet_orc_packleader_medium_helm.nut` (deleted)
  - `mod_sellswords/strings.nut`
  - `unpacked_brushes/ssu_orcs/metadata.xml`

- Removed the unused melee skill effect
  - `scripts/skills/effects/ssu_meleeskill_effect.nut` (deleted)

- Removed Thriving in Chaos, its bonuses are now part of Near Death Experience
  - `scripts/skills/perks/perk_ssu_tic.nut` (deleted)
  - `gfx/ui/perks/ssu_tic.png` (deleted)
  - `gfx/ui/perks/ssu_tic_bw.png` (deleted)
  - `mod_sellswords/hooks/skills/perks/perk_legend_near_death_experience.nut`
  - `mod_sellswords/config/ssu_y_perk_defs.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`
  - `mod_sellswords/hooks/config/strings.nut`
  - `mod_sellswords/strings.nut`
  - `scripts/!mods_preload/mod_sellswords.nut`
  - `scripts/scenarios/world/ssu_sellswords_scenario.nut`

- Merged Block Training, Skilled Blocker, and Master Blocker into one Perk
  - `scripts/skills/perks/perk_ssu_blocknormal.nut` -> `scripts/skills/perks/perk_ssu_block.nut`
  - `scripts/skills/perks/perk_ssu_blockskilled.nut` (deleted)
  - `scripts/skills/perks/perk_ssu_blockmaster.nut` (deleted)
  - `mod_sellswords/config/ssu_y_perk_defs.nut`
  - `mod_sellswords/config/ssu_z_background_perks.nut`
  - `mod_sellswords/hook_helper.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_class.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_robber_baron.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/desert_devil.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/hedge_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/swordmaster.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_commander_crusader_background.nut`
  - `mod_sellswords/strings.nut`
  - `scripts/entity/tactical/humans/ssu_baron.nut`
  - `scripts/entity/tactical/humans/ssu_baron02.nut`
  - `scripts/entity/tactical/humans/ssu_hashshashin_high.nut`
  - `scripts/entity/tactical/humans/ssu_hedge_knight.nut`
  - `scripts/entity/tactical/humans/ssu_knight.nut`
  - `scripts/entity/tactical/humans/ssu_knight_guest.nut`
  - `scripts/entity/tactical/humans/ssu_knightcommander.nut`
  - `scripts/entity/tactical/humans/ssu_lindwurm_slayer.nut`
  - `scripts/entity/tactical/humans/ssu_mercenary.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_elite.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_polearm.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_tank.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran_polearm.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran_tank.nut`

- Renamed the Special Perks
  - `scripts/skills/perks/perk_ssu_bravery.nut` -> `scripts/skills/perks/perk_ssu_special_resolve.nut`
  - `scripts/skills/perks/perk_ssu_stamina.nut` -> `scripts/skills/perks/perk_ssu_special_fatigue.nut`
  - `scripts/skills/perks/perk_ssu_hitpoints.nut` -> `scripts/skills/perks/perk_ssu_special_hitpoints.nut`
  - `scripts/skills/perks/perk_ssu_initiative.nut` -> `scripts/skills/perks/perk_ssu_special_initiative.nut`
  - `scripts/skills/perks/perk_ssu_meleeskill.nut` -> `scripts/skills/perks/perk_ssu_special_meleeskill.nut`
  - `scripts/skills/perks/perk_ssu_rangedskill.nut` -> `scripts/skills/perks/perk_ssu_special_rangedskill.nut`
  - `scripts/skills/perks/perk_ssu_rangeddefense.nut` -> `scripts/skills/perks/perk_ssu_special_rangeddefense.nut`
  - `mod_sellswords/config/ssu_y_perk_defs.nut`
  - `mod_sellswords/config/ssu_z_perks_tree_special.nut`
  - `mod_sellswords/hooks/skills/actives/charm_skill.nut`
  - `mod_sellswords/hooks/skills/actives/hex_skill.nut`
  - `mod_sellswords/hooks/skills/actives/throw_net.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_commander_ranger_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_warden_background.nut`
  - `mod_sellswords/hooks/skills/effects/bleeding_effect.nut`
  - `mod_sellswords/hooks/skills/effects/dazed_effect.nut`
  - `mod_sellswords/hooks/skills/effects/disarmed_effect.nut`
  - `mod_sellswords/hooks/skills/effects/distracted_effect.nut`
  - `mod_sellswords/hooks/skills/effects/goblin_poison_effect.nut`
  - `mod_sellswords/hooks/skills/effects/horrified_effect.nut`
  - `mod_sellswords/hooks/skills/effects/insect_swarm_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_baffled_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_zombie_poison_effect.nut`
  - `mod_sellswords/hooks/skills/effects/staggered_effect.nut`
  - `mod_sellswords/hooks/skills/effects/stunned_effect.nut`
  - `mod_sellswords/hooks/skills/effects/withered_effect.nut`
  - `mod_sellswords/strings.nut`
  - `scripts/skills/actives/ssu_throw_net_free.nut`
  - `scripts/skills/effects/ssu_distracted_effect.nut`
  - `scripts/skills/effects/ssu_fob_effect.nut`

- SSU perks now get their ID, script, tooltip and icons from their name the way Legends perks do
  - `mod_sellswords/config/ssu_y_perk_defs.nut`
  - every script under `scripts/skills/perks/` that has a perk definition (42 files)

- Removed the Iron-hide perk
  - `scripts/skills/perks/perk_ssu_ironsideweak.nut` (deleted)
  - `mod_sellswords/config/ssu_y_perk_defs.nut`
  - `mod_sellswords/strings.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_behemoth.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_elite.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_warlord.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_chosen.nut`
  - `scripts/entity/tactical/enemies/ssu_orc_packleader.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_king.nut`
  - `scripts/entity/tactical/humans/ssu_desperado_high.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran_polearm.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran_tank.nut`

- Merged Honoured Heritage into Once More Into the Breach
  - `scripts/skills/perks/perk_ssu_honorheritage.nut` (deleted)
  - `scripts/skills/perks/perk_ssu_special_resolve.nut`
  - `mod_sellswords/config/ssu_y_perk_defs.nut`
  - `mod_sellswords/strings.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_warlord.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_chosen.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/hedge_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/oathbringer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/officer.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_enemy_shaman.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_enemy_warrior.nut`
  - `scripts/entity/tactical/enemies/ssu_orc_packleader.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_king.nut`
  - `scripts/entity/tactical/humans/ssu_baron.nut`
  - `scripts/entity/tactical/humans/ssu_baron02.nut`
  - `scripts/entity/tactical/humans/ssu_hedge_knight.nut`
  - `scripts/entity/tactical/humans/ssu_honoraryknight.nut`
  - `scripts/entity/tactical/humans/ssu_knight.nut`
  - `scripts/entity/tactical/humans/ssu_knightcommander.nut`
  - `scripts/entity/tactical/humans/ssu_oathbringer.nut`

- Ravager and Trump Card now have their own perk icons
  - `gfx/ui/perks/ssu_ravager.png`
  - `gfx/ui/perks/ssu_ravager_bw.png`
  - `gfx/ui/perks/ssu_trumpcard.png`
  - `gfx/ui/perks/ssu_trumpcard_bw.png`
  - `mod_sellswords/config/ssu_y_perk_defs.nut`

- Lowered Frozen Madman mdef
  - `ssu_barbarian_madman_frozen`

- Removed the Veteran perk tree. Block Training is now in the Trained tree
  - `mod_sellswords/hooks/config/z_perks_tree_class.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`
  - `mod_sellswords/hooks/skills/backgrounds/veteran_background_hooks.nut` -> `mod_sellswords/hooks/skills/backgrounds/trained_background_hooks.nut`
  - `mod_sellswords/strings.nut`

- Reworked the Special Resolve Perk
  - `scripts/skills/perks/perk_ssu_special_resolve.nut`
  - `mod_sellswords/strings.nut`

- Reworked the Special Initiative Perk
  - `scripts/skills/perks/perk_ssu_special_initiative.nut`
  - `mod_sellswords/strings.nut`

- Reworked the Special Fatigue Perk
  - `scripts/skills/perks/perk_ssu_special_fatigue.nut`
  - `scripts/skills/actives/ssu_stamina_skill.nut` (deleted)
  - `mod_sellswords/strings.nut`

- Total Cover is now the Special Melee Defense perk
  - `scripts/skills/perks/perk_ssu_totalcover.nut` -> `scripts/skills/perks/perk_ssu_special_meleedefense.nut`
  - `gfx/ui/perks/ssu_totalcover.png` -> `gfx/ui/perks/ssu_special_meleedefense.png`
  - `gfx/ui/perks/ssu_totalcover_bw.png` -> `gfx/ui/perks/ssu_special_meleedefense_bw.png`
  - `mod_sellswords/config/ssu_z_perks_tree_special.nut`
  - `mod_sellswords/config/ssu_y_perk_defs.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_defense.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_elite.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_footman.nut`
  - `mod_sellswords/strings.nut`
  - `scripts/entity/tactical/enemies/ssu_deathknight.nut`
  - `scripts/entity/tactical/enemies/ssu_fallenbetrayer.nut`
  - `scripts/entity/tactical/humans/ssu_honoraryknight.nut`
  - `scripts/entity/tactical/humans/ssu_infantry.nut`
  - `scripts/entity/tactical/humans/ssu_knight.nut`
  - `scripts/entity/tactical/humans/ssu_knight_guest.nut`
  - `scripts/entity/tactical/humans/ssu_knightcommander.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_lieutenant.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_tank.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran_tank.nut`
  - `scripts/skills/effects/ssu_bolstered_effect.nut`

- Reworked the Special Melee Skill Perk
  - `scripts/skills/perks/perk_ssu_special_meleeskill.nut`
  - `mod_sellswords/strings.nut`

- Removed SSU Clarity
  - `scripts/skills/perks/perk_ssu_clarity.nut` (deleted)
  - `scripts/skills/effects/ssu_clarity_effect.nut` (deleted)
  - `scripts/skills/effects/ssu_clarity_effect_permanent.nut` (deleted)
  - `scripts/skills/actives/ssu_clarity_skill.nut` (deleted)
  - `mod_sellswords/config/ssu_y_perk_defs.nut`
  - `mod_sellswords/strings.nut`
  - `mod_sellswords/hook_helper.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_stollwurm.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_stollwurm_tail.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_boss.nut`
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`
  - `scripts/entity/tactical/enemies/ssu_fallenbetrayer.nut`
  - `scripts/entity/tactical/enemies/ssu_zombieswordmaster.nut`
  - `scripts/entity/tactical/humans/ssu_baron.nut`
  - `scripts/entity/tactical/humans/ssu_baron02.nut`
  - `scripts/entity/tactical/humans/ssu_hashshashin_high.nut`
  - `scripts/entity/tactical/humans/ssu_paladin_guest.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_elite.nut`

- Reworked how the Special perks are handed out. A brother who is generated with 3 talent stars in an attribute now gets the Special perk of that attribute on the last row of his perk tree
  - `mod_sellswords/config/ssu_z_perks_tree_special.nut`
  - `mod_sellswords/hook_helper.nut`
  - `mod_sellswords/hooks/entity/tactical/player.nut`
  - `mod_sellswords/hooks/states/world_state.nut`

- Moved the remnant Special perks into regular trait trees
  - `mod_sellswords\hooks\config\z_perks_tree_traits.nut`

- Bleeding, Freezing, and Poisoned arrows/bolts now only apply their effect when the hit deals at least the minimum Hitpoint damage needed (this is the same as all other bleeds and poisons btw)
  - `scripts/skills/effects/ssu_bleeding_arrows_effect.nut`
  - `scripts/skills/effects/ssu_freezing_arrows_effect.nut`
  - `scripts/skills/effects/ssu_poisoned_arrows_effect.nut`

- Reworked Phantom arrows/bolts. Every ranged hit is now followed by a phantom strike for 20% of the damage, growing by 10% with every consecutive hit up to 100%. A miss resets it, and the effect tooltip now shows the hit count and the damage of the next strike
  - `scripts/skills/effects/ssu_phantom_strike_effect.nut`
  - `mod_sellswords/hooks/skills/actives/aimed_shot.nut`
  - `mod_sellswords/strings.nut`

- Removed the SSU changes to Escape Artist (we have FoM now)
  - `mod_sellswords/hooks/skills/perks/perk_legend_escape_artist.nut` (deleted)
  - `mod_sellswords/hooks/skills/perks/perk_legend_freedom_of_movement.nut`
  - `mod_sellswords/hooks/skills/actives/throw_net.nut`
  - `mod_sellswords/hooks/config/strings.nut`
  - `mod_sellswords/strings.nut`
  - `scripts/skills/actives/ssu_throw_net_free.nut`
  - `scripts/skills/perks/perk_ssu_armor_mastery_cloth.nut`
  - `scripts/entity/tactical/humans/ssu_hashshashin.nut`
  - `scripts/entity/tactical/humans/ssu_hashshashin_high.nut`
  - `scripts/entity/tactical/humans/ssu_lindwurm_slayer.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_elite.nut`

- Veteran Sellswords now show up for hire as often as regular Sellswords
  - `mod_sellswords/hook_helper.nut`

- Removed the unused helpers from the hook helper
  - `mod_sellswords/hook_helper.nut`

- Added the Old Swordmaster Origin
  - `mod_sellswords/hooks/events/events/dlc2/location/fountain_of_youth_event.nut`
  - `mod_sellswords/hooks/events/events/legends/legend_swordmaster_fav_enemy_event.nut`
  - `mod_sellswords/hooks/events/events/swordmaster_teaches_event.nut`
  - `mod_sellswords/hooks/states/asset_manager.nut`
  - `scripts/events/events/ssu_blade_cheers_retired_soldier_event.nut`
  - `scripts/events/events/ssu_blade_duel_event.nut`
  - `scripts/events/events/ssu_blade_intro_event.nut`
  - `scripts/events/events/ssu_blade_leaves_event.nut`
  - `scripts/events/events/ssu_blade_mocks_hedge_knight_event.nut`
  - `scripts/events/events/ssu_blade_north_and_south_event.nut`
  - `scripts/events/events/ssu_blade_old_age_event.nut`
  - `scripts/events/events/ssu_blade_returns_event.nut`
  - `scripts/events/events/ssu_blade_teaches_perk_event.nut`
  - `scripts/scenarios/world/ssu_blade_scenario.nut`
  - `scripts/skills/backgrounds/ssu_the_blade_background.nut`
  - `scripts/skills/perks/perk_ssu_ablauffen.nut`
  - `scripts/skills/perks/perk_ssu_boxstep.nut`
  - `scripts/skills/perks/perk_ssu_zornhau.nut`
  - `mod_sellswords/config/ssu_scenarios.nut`
  - `mod_sellswords/config/ssu_y_perk_defs.nut`
  - `mod_sellswords/strings.nut`

- Trump Card now applies the regular Distracted effect
  - `scripts/skills/perks/perk_ssu_trumpcard.nut`
  - `scripts/skills/effects/ssu_distracted_effect.nut` (deleted)
  - `mod_sellswords/strings.nut`

- Fixed the legendary Sellsword tower staying on the map after it was beaten
  - `scripts/entity/world/locations/ssu_ss_camp_location.nut`

- Fixed the Ghost racial hook overwriting the Legends ghost effects (used by Wichts)
  - `mod_sellswords/hooks/skills/racial/ghost_racial.nut`

- Renamed some icons to match the item name
  - `scripts\items\weapons\greenskins\ssu_orc_staff.nut`
  - `scripts\items\weapons\special\ssu_legendary_axe.nut`
  - `scripts\items\weapons\special\ssu_legendary_cleaver.nut`
  - `scripts\items\weapons\special\ssu_legendary_hammer.nut`
  - `scripts\items\weapons\special\ssu_legendary_spear.nut`
  - `scripts\items\weapons\special\ssu_legendary_sword.nut`

- Removed Grimwar's Staff (`ssu_named_staff`)
  - `mod_sellswords/config/ssu_items.nut`
  - `mod_sellswords/strings.nut`
  - `unpacked_brushes/ssu_weapons/metadata.xml`
  - `gfx/ui/items/weapons/melee/ssu_staff_01.png` (deleted)
  - `gfx/ui/items/weapons/melee/ssu_staff_01_70x70.png` (deleted)
  - `scripts/items/weapons/named/ssu_named_staff.nut` (deleted)
  - `unpacked_brushes/ssu_weapons/weapon/icon_staff_01.png` (deleted)
  - `unpacked_brushes/ssu_weapons/weapon/icon_staff_01_bloodied.png` (deleted)

- Added two Legendary Weapons, the Crossbow and Sling
  - `mod_sellswords/strings.nut`
  - `scripts/items/weapons/special/ssu_legendary_crossbow.nut`
  - `scripts/items/weapons/special/ssu_legendary_sling.nut`
  - `scripts/skills/actives/ssu_afarit_stone_skill.nut`
  - `scripts/skills/actives/ssu_reload_bolas_skill.nut`
  - `scripts/skills/actives/ssu_shoot_bolas_skill.nut`
  - `unpacked_brushes/ssu_weapons/metadata.xml`
  - `mod_sellswords/config/ssu_a_global.nut`
  - `scripts/ai/tactical/agents/ssu_afarit_ifrit_agent.nut`
  - `scripts/ai/tactical/behaviors/ssu_afarit_ai_merge.nut`
  - `scripts/ai/tactical/behaviors/ssu_afarit_ai_move_to_merge.nut`
  - `scripts/entity/tactical/enemies/ssu_afarit_ifrit.nut`
  - `scripts/entity/tactical/enemies/ssu_afarit_ifrit_medium.nut`
  - `scripts/skills/actives/ssu_afarit_merge_skill.nut`
  - `scripts/skills/actives/ssu_afarit_throw_skill.nut`

- Added King Gob to the Goblin City
  - `mod_sellswords/config/ssu_a_global.nut`
  - `mod_sellswords/config/ssu_a_spawn_troops.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_attack_bow.nut`
  - `mod_sellswords/hooks/entity/world/locations/legendary/unique_goblin_city_location.nut`
  - `mod_sellswords/strings.nut`
  - `scripts/entity/tactical/enemies/ssu_goblin_king.nut`
  - `unpacked_brushes/ssu_goblin/metadata.xml`
  - `unpacked_brushes/ssu_orientation/enemy_icons/ss_king_gob.png`
  - `unpacked_brushes/ssu_orientation/metadata.xml`

- Renamed the Dryad and Undead brushes
  - `unpacked_brushes/ssu_dryad/metadata.xml`
  - `unpacked_brushes/ssu_undead/metadata.xml`
  - `brushes/ssu_dryad_entities.brush` (deleted)
  - `brushes/ssu_necro_entities.brush` (deleted)
  - `gfx/ssu_dryad_entities.png` (deleted)
  - `gfx/ssu_necro_entities.png` (deleted)

- The Dryad unit you get from Yggdrasil is now a Tamer (rather than a Warrior) and fixed it ignoring Roster size limit
  - `scripts\events\events\ssu_dryad_tree_enter_event.nut`

- Fixed the Sunken Library event (while playing Lorekeeper) ignoring Roster size limit
  - `scripts/events/events/dlc6/location/ssu_necro_sunken_library_event.nut`

- Removed the weapon pivot code that was only used by the old Reach Advantage perk
  - `mod_sellswords/hooks/entity/tactical/actor.nut`
  - `mod_sellswords/config/ssu_weapon_pivot.nut` (deleted)

- Removed the unused Bandage effect
  - `mod_sellswords/strings.nut`
  - `scripts/skills/effects/ssu_bandage_effect.nut` (deleted)

- Renamed the Legendary Weapon effects to `ssu_legendary_*_effect`, IDs included
  - `buildscript/wiki/make_wiki.py`
  - `mod_sellswords/strings.nut`
  - `scripts/items/weapons/special/ssu_legendary_axe.nut`
  - `scripts/items/weapons/special/ssu_legendary_cleaver.nut`
  - `scripts/items/weapons/special/ssu_legendary_dagger.nut`
  - `scripts/items/weapons/special/ssu_legendary_hammer.nut`
  - `scripts/items/weapons/special/ssu_legendary_sword.nut`
  - `scripts/skills/effects/ssu_bone_cleaver_effect.nut` -> `scripts/skills/effects/ssu_legendary_cleaver_effect.nut`
  - `scripts/skills/effects/ssu_earth_hammer_effect.nut` -> `scripts/skills/effects/ssu_legendary_hammer_effect.nut`
  - `scripts/skills/effects/ssu_ice_axe_effect.nut` -> `scripts/skills/effects/ssu_legendary_axe_effect.nut`
  - `scripts/skills/effects/ssu_lightning_sword_effect.nut` -> `scripts/skills/effects/ssu_legendary_sword_effect.nut`
  - `scripts/skills/effects/ssu_obsidian_dagger_effect.nut` -> `scripts/skills/effects/ssu_legendary_dagger_effect.nut`

- Renamed the Sequence effects to `ssu_sequence_*_effect`, IDs included
  - `buildscript/wiki/make_wiki.py`
  - `mod_sellswords/config/ssu_sequence_logic.nut`
  - `mod_sellswords/hooks/skills/actives/footwork.nut`
  - `mod_sellswords/hooks/skills/actives/legend_climb_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_evasion_skill.nut`
  - `mod_sellswords/hooks/skills/actives/rotation.nut`
  - `mod_sellswords/strings.nut`
  - `scripts/items/misc/anatomist/ssu_sequence_item.nut`
  - `scripts/skills/effects/ssu_sequence_effect.nut`
  - `scripts/skills/effects/ssu_alp_sequence_effect.nut` -> `scripts/skills/effects/ssu_sequence_alp_effect.nut`
  - `scripts/skills/effects/ssu_basilisk_sequence_effect.nut` -> `scripts/skills/effects/ssu_sequence_basilisk_effect.nut`
  - `scripts/skills/effects/ssu_direwolf_sequence_effect.nut` -> `scripts/skills/effects/ssu_sequence_direwolf_effect.nut`
  - `scripts/skills/effects/ssu_ghoul_sequence_effect.nut` -> `scripts/skills/effects/ssu_sequence_ghoul_effect.nut`
  - `scripts/skills/effects/ssu_goblin_sequence_effect.nut` -> `scripts/skills/effects/ssu_sequence_goblin_effect.nut`
  - `scripts/skills/effects/ssu_hyena_sequence_effect.nut` -> `scripts/skills/effects/ssu_sequence_hyena_effect.nut`
  - `scripts/skills/effects/ssu_orc_sequence_effect.nut` -> `scripts/skills/effects/ssu_sequence_orc_effect.nut`
  - `scripts/skills/effects/ssu_schrat_sequence_effect.nut` -> `scripts/skills/effects/ssu_sequence_schrat_effect.nut`
  - `scripts/skills/effects/ssu_serpent_sequence_effect.nut` -> `scripts/skills/effects/ssu_sequence_serpent_effect.nut`
  - `scripts/skills/effects/ssu_spider_sequence_effect.nut` -> `scripts/skills/effects/ssu_sequence_spider_effect.nut`
  - `scripts/skills/effects/ssu_unhold_sequence_effect.nut` -> `scripts/skills/effects/ssu_sequence_unhold_effect.nut`
  - `scripts/skills/effects/ssu_vampire_sequence_effect.nut` -> `scripts/skills/effects/ssu_sequence_vampire_effect.nut`
  - `scripts/skills/effects/ssu_wurm_sequence_effect.nut` -> `scripts/skills/effects/ssu_sequence_wurm_effect.nut`

- Gave the Legendary Flail, Sling, and Crossbow their own effects and moved the passives they granted to them
  - `mod_sellswords/hooks/config/tactical_entity_common.nut`
  - `mod_sellswords/strings.nut`
  - `scripts/items/weapons/special/ssu_legendary_crossbow.nut`
  - `scripts/items/weapons/special/ssu_legendary_flail.nut`
  - `scripts/items/weapons/special/ssu_legendary_sling.nut`
  - `scripts/skills/actives/ssu_afarit_stone_skill.nut`
  - `scripts/skills/effects/ssu_legendary_crossbow_effect.nut`
  - `scripts/skills/effects/ssu_legendary_flail_effect.nut`
  - `scripts/skills/effects/ssu_legendary_sling_effect.nut`

- Fixed the Stollwurm's Acid Flask not being refilled by the Alchemy profession
  - `mod_sellswords/strings.nut`
  - `scripts/items/tools/ssu_acid_flask_item_02.nut`
  - `scripts/skills/actives/ssu_throw_acid_flask_02.nut`

- Fixed the wiki script after the recent renames
  - `buildscript/wiki/make_wiki.py`

- Added the new Nomad Legendary Location and its residents
  - `mod_sellswords/config/ssu_a_global.nut`
  - `mod_sellswords/config/ssu_a_spawn_troops.nut`
  - `mod_sellswords/config/ssu_armors.nut`
  - `mod_sellswords/config/ssu_helmets.nut`
  - `mod_sellswords/config/ssu_legendary_locations.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_attack_bow.nut`
  - `mod_sellswords/strings.nut`
  - `scripts/entity/tactical/enemies/ssu_afarit.nut`
  - `scripts/entity/tactical/humans/ssu_nomad_blessed.nut`
  - `scripts/entity/tactical/humans/ssu_nomad_holy_leader.nut`
  - `scripts/entity/world/locations/ssu_oasis_paradise_location.nut`
  - `scripts/events/events/ssu_oasis_paradise_enter_event.nut`
  - `scripts/mapgen/templates/tactical/ssu_tactical_oasis_paradise.nut`
  - `scripts/skills/actives/ssu_afarit_boss_throw_skill.nut`
  - `scripts/skills/effects/ssu_legendary_sling_effect.nut`
  - `unpacked_brushes/ssu_nomad/metadata.xml`
  - `unpacked_brushes/ssu_orientation/enemy_icons/ss_afarit.png`
  - `unpacked_brushes/ssu_orientation/enemy_icons/ss_nomad_blessed.png`
  - `unpacked_brushes/ssu_orientation/enemy_icons/ss_nomad_holy_leader.png`
  - `unpacked_brushes/ssu_orientation/metadata.xml`

- Peasant Militia no longer gives recruits a random Specialist perk or loses relations with nobles each day, recruits are instead 50% cheaper to hire and maintain
  - `mod_sellswords/hooks/scenarios/world/militia_scenario.nut`
  - `mod_sellswords/hooks/skills/traits/legend_hate_nobles_trait.nut`
  - `mod_sellswords/strings.nut`

- Special arrows and bolts now list their effect and refill cost as tooltip lines instead of in the description
  - `scripts/items/ammo/ssu_quiver_of_*.nut`
  - `mod_sellswords/strings.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.24

- Sequences and their upgraded effects now use the Legends anatomist potion icons instead
  - `scripts/items/misc/anatomist/ssu_basilisk_sentry_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_basilisk_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_demon_alp_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_enraged_hyena_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_greenwood_schrat_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_redback_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_rock_unhold_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_skin_ghoul_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_stollwurm_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_white_direwolf_sequence_item.nut`
  - `scripts/skills/effects/ssu_alp_sequence_effect.nut`
  - `scripts/skills/effects/ssu_basilisk_sequence_effect.nut`
  - `scripts/skills/effects/ssu_direwolf_sequence_effect.nut`
  - `scripts/skills/effects/ssu_ghoul_sequence_effect.nut`
  - `scripts/skills/effects/ssu_hyena_sequence_effect.nut`
  - `scripts/skills/effects/ssu_schrat_sequence_effect.nut`
  - `scripts/skills/effects/ssu_spider_sequence_effect.nut`
  - `scripts/skills/effects/ssu_unhold_sequence_effect.nut`
  - `scripts/skills/effects/ssu_wurm_sequence_effect.nut`

- Fixed Unarmed Mastery lowering the Action Point cost of Hand to Hand twice (to 2 instead of 3)
  - `mod_sellswords/hooks/skills/perks/perk_legend_mastery_unarmed.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.23

- Fixed SSU overwriting the skills for the Named Longsword
  - `mod_sellswords\hooks\items\weapons\named\legend_named_longsword.nut`

- Miners now have an equal chance to start with either a Pickaxe or a Heavy Mining Pick
  - `mod_sellswords/hooks/skills/backgrounds/miner_background.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.22

- Fire Arrows and Fire Bolts now deal fire damage instead of piercing damage and ignite the tile they hit, rather than adding a second fire hit on top of the shot
  - `scripts/skills/effects/ssu_flaming_arrows_effect.nut`
  - `mod_sellswords/strings.nut`

- Rewrote the text for most of the SSU contracts and events
  - `mod_sellswords/strings.nut`
  - `scripts/contracts/contracts/ssu_destroy_rebellions_contract.nut`
  - `scripts/contracts/contracts/ssu_explore_treasures_contract.nut`
  - `scripts/contracts/contracts/ssu_purge_infection_contract.nut`

- The stolen relic of Recover Lost Treasures now has a name, the contract text referred to it but none was ever set
  - `scripts/contracts/contracts/ssu_explore_treasures_contract.nut`
  - `mod_sellswords/strings.nut`

- Retreating from the World Tree now shows a text instead of an empty event
  - `scripts/events/events/ssu_dryad_tree_enter_event.nut`
  - `mod_sellswords/strings.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.21

- Skullsplitter's Cull refund now gives back half the cost for killing a Breaking enemy too, the same as Wavering
  - `scripts/skills/perks/perk_ssu_hack_spm.nut`
  - `mod_sellswords/strings.nut`

- Fixed southern recruits crashing the roster from the new Legends southern name split
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`

- Removed SSU's Chain Lightning hooks
  - `mod_sellswords/hooks/skills/actives/legend_chain_lightning_skill.nut` (deleted)
  - `mod_sellswords/strings.nut`

- Fixed Auto Level not letting you confirm a level up when one of the rolls was +0
  - `ui/mods/mod_sellswords/ssu_auto_level.js`

- Added a Level Up Picks setting next to Auto Level
  - `scripts/!mods_preload/mod_sellswords.nut`
  - `mod_sellswords/hooks/entity/tactical/player.nut`
  - `ui/mods/mod_sellswords/ssu_auto_level.js`
  - `mod_sellswords/strings.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.20

- Fixed syntax
 - `mod_sellswords\hooks\items\misc\anatomist\apotheosis_potion_item.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.19

- Cleaned up SSUs custom dual-wield positioning
  - `mod_sellswords\config\ssu_dual_wield.nut`

- Furinkazan moved from row 4 to row 5
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`
  - `mod_sellswords/strings.nut`

- Audacious Charge adds Furinkazan to the perk tree again
  - `scripts/skills/perks/perk_ssu_audaciouscharge.nut`
  - `mod_sellswords/strings.nut`

- Swapped all Pacifist entries for Peaceful (Pacifist is phased out)
  - `mod_sellswords/config/ssu_z_background_perks.nut`

- Added a Fatigue Recovery Rework setting (enabled by default). It's calc'd as Fatigue recovery - 5, plus 1 for every 10 current Maximum Fatigue (10 + 1 per 10 for a normal brother). The Fatigue tooltip explains it and shows the recovery per turn if you are interested
  - `scripts/!mods_preload/mod_sellswords.nut`
  - `mod_sellswords/hooks/entity/tactical/actor.nut`
  - `mod_sellswords/hooks/ui/screens/tooltip/tooltip_events.nut`
  - `mod_sellswords/strings.nut`

- Auto Level mod setting reworked
  - `mod_sellswords/config/ssu_auto_level.nut`
  - `mod_sellswords/strings.nut`

- The Apotheosis Potion now grants a Veteran level up instead of its permanent +1 Hitpoints and Fatigue
  - `mod_sellswords/hooks/items/misc/anatomist/apotheosis_potion_item.nut` (new)
  - `mod_sellswords/strings.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.18

- Freedom of Movement's Ranged Defense chance to dodge nets now also dodges roots and webs
  - `mod_sellswords/hooks/skills/effects/rooted_effect.nut`
  - `mod_sellswords/hooks/skills/effects/web_effect.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_escape_artist.nut`
  - `mod_sellswords/strings.nut`

- Removed Freedom of Movement's free Break Free at the start of the turn
  - `mod_sellswords/hooks/skills/perks/perk_legend_freedom_of_movement.nut` (deleted)

- Furinkazan is now in the Fast tree (row 4) instead of being added by other perks, and replaces Navigator there
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`
  - `mod_sellswords/hooks/skills/perks/perk_footwork.nut` (deleted)
  - `mod_sellswords/hooks/skills/perks/perk_legend_athlete.nut` (deleted)
  - `mod_sellswords/hooks/skills/perks/perk_legend_evasion.nut` (deleted)
  - `mod_sellswords/hooks/skills/perks/perk_rotation.nut` (deleted)
  - `mod_sellswords/hooks/skills/perks/perk_legend_twirl.nut`
  - `mod_sellswords/hooks/skills/actives/footwork.nut`
  - `scripts/skills/perks/perk_ssu_audaciouscharge.nut`

- Reworked Furinkazan to discount movement skills that end in an attack, Freedom of Movement discounts the regular movement skills
  - `scripts/skills/perks/perk_ssu_furinkazan.nut`
  - `scripts/skills/actives/ssu_charge.nut`
  - `mod_sellswords/hooks/skills/actives/footwork.nut`
  - `mod_sellswords/hooks/skills/actives/legend_climb_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_evasion_skill.nut`
  - `mod_sellswords/hooks/skills/actives/rotation.nut`
  - `mod_sellswords/hooks/skills/actives/lunge_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_freedom_of_movement.nut`
  - `mod_sellswords/strings.nut`

- Changed some enemies to have Freedom of Movement instead of Furinkazan
  - `scripts/entity/tactical/humans/ssu_sellsword_tank.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran_tank.nut`
  - `scripts/entity/tactical/enemies/ssu_necro_ghost_praetorian_boss.nut`

- Updated the origin group to the new Legends format
  - `mod_sellswords/config/ssu_scenarios.nut`

- Skullsplitter now gives Hack its extra attack
  - `mod_sellswords/hooks/skills/actives/chop.nut`
  - `mod_sellswords/strings.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.17

- Added Magic Concepts compatibility so SSU's enemies can be charmed
  - `mod_sellswords/hooks_mc/charmed_units.nut`
  - `scripts/!mods_preload/mod_sellswords.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.16

- Merged Escape Artist's effects into Freedom of Movement. Beast Slayers and the Sellswords origin setting now use Freedom of Movement instead
  - `mod_sellswords/hooks/skills/perks/perk_legend_escape_artist.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_freedom_of_movement.nut`
  - `mod_sellswords/hooks/skills/actives/throw_net.nut`
  - `scripts/skills/actives/ssu_throw_net_free.nut`
  - `scripts/skills/perks/perk_ssu_armor_mastery_cloth.nut`
  - `mod_sellswords/hooks/scenarios/world/beast_hunters_scenario.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_class.nut`
  - `scripts/!mods_preload/mod_sellswords.nut`
  - `scripts/scenarios/world/ssu_sellswords_scenario.nut`
  - `mod_sellswords/strings.nut`

- Fixed Glorious Venom
  - `scripts/skills/traits/ssu_gladiator_scorpion_trait.nut`

- Removed the SSU version of Reach Advantage, perk trees and bros that had it now get the Legends Reach Advantage instead
  - `mod_sellswords/hooks/config/z_perks_tree_weapons.nut`
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`
  - `scripts/skills/perks/perk_ssu_reachadvantage.nut`

- Knight faction helmets are now built as layered helmet sets instead of their own items
  - `mod_sellswords/config/ssu_helmets.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/knight.nut`
  - `scripts/entity/tactical/humans/ssu_honoraryknight.nut`
  - `scripts/entity/tactical/humans/ssu_knight.nut`
  - `scripts/entity/tactical/humans/ssu_knightcommander.nut`
  - `scripts/entity/tactical/humans/ssu_knight_guest.nut`

- Removed the unused Orc helmets SSU was creating
  - `scripts/entity/tactical/enemies/ssu_orc_grunt.nut`
  - `scripts/entity/tactical/enemies/ssu_orc_packleader.nut`
  - `mod_sellswords/config/ssu_helmets.nut`

- Each Dryad armour and helmet piece now has its own icons and sprites instead of being a numbered variant of a shared one
  - `scripts/items/legend_armor/*/ssu_dryad_*.nut`
  - `scripts/items/legend_helmets/*/ssu_dryad_*.nut`
  - `gfx/ui/items/legend_armor/ssu_dryad_*.png`
  - `gfx/ui/items/legend_helmets/ssu_dryad_icon_helmet_*.png`
  - `unpacked_brushes/ssu_dryad_entities`

- Fixed the Sellsword background putting Skilled Blocker in its perk tree instead of Block Training, the perk it starts with
  - `mod_sellswords/config/ssu_z_background_perks.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.15

- Retaliation now has a 35% chance to apply Stunned with Mace Mastery
  - `mod_sellswords/hooks/skills/effects/legend_return_favor_effect.nut`
  - `mod_sellswords/hooks/skills/actives/return_favor.nut`
  - `mod_sellswords/hooks/config/strings.nut`
  - `mod_sellswords/strings.nut`

- Removed the outdated line about injuring Undead from the Flurry of Blows tooltip
  - `mod_sellswords/strings.nut`

- The noble soldiers sent to help in the Rebellion contract now fight beside you as AI allies instead of joining your Roster
  - `scripts/contracts/contracts/ssu_destroy_rebellions_contract.nut`

- Fixed the Kriegsgeist and its fragments taking no damage
  - `scripts/entity/tactical/enemies/ssu_necro_ghost_praetorian_boss.nut`
  - `scripts/entity/tactical/enemies/ssu_necro_ghost_praetorian_boss_fragment.nut`

- Oathtakers now get the Light, Medium, and Heavy Armour perk trees
  - `mod_sellswords/config/ssu_z_paladin_perk_trees.nut`

- Moved Throw Sand for new recruits from the Gladiators origin to the Nomad Tribe origin
  - `mod_sellswords/hooks/scenarios/world/gladiators_scenario.nut`
  - `mod_sellswords/hooks/scenarios/world/legends_nomad_scenario.nut`
  - `mod_sellswords/strings.nut`

- Fire Shell longer ends your resumed (after waiting) turn with Firearm Mastery
  - `scripts/skills/actives/ssu_fire_shell.nut`
  - `mod_sellswords/strings.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.14

- Fixed an error when Charge hits a target while the charger has no melee attack
  - `scripts/skills/actives/ssu_charge.nut`

- Fixed Rapid Shots erroring on its follow-up shots and leaving the shooter stuck busy
  - `scripts/skills/actives/ssu_rapid_shots.nut`

- Fixed an error when a Knight is created outside of combat, like for the Decisive Battle contract
  - `mod_sellswords/hooks/entity/tactical/humans/knight.nut`

- Fixed the Brigand Captain having no orientation icon
  - `unpacked_brushes/ssu_orientation/metadata.xml`
  - `unpacked_brushes/ssu_orientation/enemy_icons/ss_brigand_captain.png`

- Fixed a flintlock held in the off hand doing far too little damage if a melee weapon was in the mainhand
  - `scripts/skills/actives/ssu_fire_shot.nut`
  - `mod_sellswords/config/ssu_firearms.nut`

- Brigand Pirates are now actually called Pirates
  - `mod_sellswords\strings.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.13

- Rapid Shots no longer has a hit chance bonus and now costs 1.5 AP for each loaded shot, rounded up
  - `scripts/skills/actives/ssu_rapid_shots.nut`
  - `mod_sellswords/strings.nut`

- Fixed the AI almost never using Take Aim, it now takes aim with the AP it can no longer shoot or reload with
  - `scripts/skills/actives/ssu_take_aim.nut`

- Fixed gunners walking to another tile before firing when they already had a target in range
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_engage_ranged.nut`

- Winter's Touch is no longer given for killing the Ijirok. Return to the Icy Cave with a brother wearing both Ijirok pieces to duel a stronger madman for it
  - `mod_sellswords/hooks/events/events/dlc4/location/icy_cave_enter_event.nut`
  - `mod_sellswords/hooks/entity/tactical/player.nut`
  - `mod_sellswords/hooks/events/events/dlc4/location/tundra_elk_destroyed_event.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_madman_frozen.nut`
  - `mod_sellswords/strings.nut`

- Winter's Touch is now a one-handed axe with one-handed axe skills
  - `scripts/items/weapons/special/ssu_legendary_axe.nut`
  - `mod_sellswords/strings.nut`
  - `unpacked_brushes/ssu_weapons/metadata.xml`

- SSU legendary weapons no longer have durability
  - `scripts/items/weapons/special/ssu_legendary_axe.nut`
  - `scripts/items/weapons/special/ssu_legendary_cleaver.nut`
  - `scripts/items/weapons/special/ssu_legendary_dagger.nut`
  - `scripts/items/weapons/special/ssu_legendary_flail.nut`
  - `scripts/items/weapons/special/ssu_legendary_hammer.nut`
  - `scripts/items/weapons/special/ssu_legendary_spear.nut`
  - `scripts/items/weapons/special/ssu_legendary_sword.nut`
  - `mod_sellswords/strings.nut`

- Flintlock and Brace of Flintlocks now have durability
  - `scripts/items/weapons/ssu_flintlock.nut`
  - `scripts/items/weapons/ssu_flintlocks.nut`

- SSU weapons now add their vanilla and Legends skills through ::Legends.Actives.grant
  - `mod_sellswords/hooks/items/weapons/goedendag.nut`
  - `mod_sellswords/hooks/items/weapons/greenskins/legend_man_mangler.nut`
  - `mod_sellswords/hooks/items/weapons/greenskins/legend_meat_hacker.nut`
  - `mod_sellswords/hooks/items/weapons/legend_swordstaff.nut`
  - `mod_sellswords/hooks/items/weapons/named/legend_named_longsword.nut`
  - `mod_sellswords/hooks/items/weapons/named/legend_named_swordstaff.nut`
  - `scripts/items/weapons/barbarians/ssu_war_axe.nut`
  - `scripts/items/weapons/dryad/ssu_dryad_bow.nut`
  - `scripts/items/weapons/dryad/ssu_dryad_cleaver.nut`
  - `scripts/items/weapons/dryad/ssu_dryad_flail.nut`
  - `scripts/items/weapons/dryad/ssu_dryad_spear.nut`
  - `scripts/items/weapons/greenskins/ssu_orc_mace.nut`
  - `scripts/items/weapons/greenskins/ssu_orc_spear.nut`
  - `scripts/items/weapons/greenskins/ssu_orc_staff.nut`
  - `scripts/items/weapons/greenskins/ssu_orc_sword.nut`
  - `scripts/items/weapons/named/ssu_named_bastardsword.nut`
  - `scripts/items/weapons/named/ssu_named_katar.nut`
  - `scripts/items/weapons/named/ssu_named_orc_axe_infantry.nut`
  - `scripts/items/weapons/named/ssu_named_orc_hammer_2h.nut`
  - `scripts/items/weapons/named/ssu_named_orc_mace_2h.nut`
  - `scripts/items/weapons/named/ssu_named_orc_sword_1h.nut`
  - `scripts/items/weapons/named/ssu_named_orc_sword_2h.nut`
  - `scripts/items/weapons/special/ssu_legendary_axe.nut`
  - `scripts/items/weapons/special/ssu_legendary_cleaver.nut`
  - `scripts/items/weapons/special/ssu_legendary_dagger.nut`
  - `scripts/items/weapons/special/ssu_legendary_hammer.nut`
  - `scripts/items/weapons/special/ssu_legendary_spear.nut`
  - `scripts/items/weapons/special/ssu_legendary_sword.nut`
  - `scripts/items/weapons/ssu_advancedfirelance.nut`
  - `scripts/items/weapons/ssu_heavy_mining_pick.nut`
  - `scripts/items/weapons/ssu_kriegsmesser.nut`
  - `scripts/items/weapons/ssu_longaxe.nut`
  - `scripts/items/weapons/ssu_polehammer.nut`
  - `scripts/items/weapons/ssu_polemace.nut`
  - `scripts/items/weapons/ssu_swordlance.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.12

- Added the Brigand and Veteran Brigand
  - `scripts/entity/tactical/enemies/ssu_brigand.nut`
  - `scripts/entity/tactical/enemies/ssu_brigand_veteran.nut`
  - `scripts/ai/tactical/agents/ssu_brigand_agent.nut`
  - `mod_sellswords/config/ssu_a_global.nut`
  - `mod_sellswords/config/ssu_a_spawn_troops.nut`
  - `mod_sellswords/config/ssu_faction_sellswords.nut`
  - `mod_sellswords/config/ssu_armors_extra.nut`
  - `mod_sellswords/config/ssu_helmets_extra.nut`
  - `mod_sellswords/config/ssu_spawnlist_bandits.nut`
  - `mod_sellswords/hooks/config/z_legends_fav_enemies.nut`
  - `mod_sellswords/strings.nut`

- Changed the background skill for Sellswords
  - `mod_sellswords\config\ssu_z_background_perks.nut`

- Fixed Puncture getting the Double Grip damage bonus
  - `mod_sellswords/hooks/skills/actives/puncture.nut`

- Added the Captain's Tricorn vanity helmet layer
  - `scripts/items/legend_helmets/vanity/ssu_captains_tricorn.nut`
  - `unpacked_brushes/ssu_equipment/metadata.xml`
  - `mod_sellswords/strings.nut`

- Added the Brigand Captain
  - `scripts/entity/tactical/enemies/ssu_brigand_captain.nut`
  - `scripts/ai/tactical/agents/ssu_brigand_captain_agent.nut`
  - `scripts/entity/tactical/enemies/ssu_brigand.nut`
  - `mod_sellswords/config/ssu_a_global.nut`
  - `mod_sellswords/config/ssu_a_spawn_troops.nut`
  - `mod_sellswords/config/ssu_faction_sellswords.nut`
  - `mod_sellswords/config/ssu_armors_extra.nut`
  - `mod_sellswords/config/ssu_helmets_extra.nut`
  - `mod_sellswords/config/ssu_spawnlist_bandits.nut`
  - `mod_sellswords/hooks/config/z_legends_fav_enemies.nut`
  - `mod_sellswords/strings.nut`

- Doubled how often the new units show up in parties
  - `mod_sellswords/config/ssu_spawnlist_nobles.nut`
  - `mod_sellswords/config/ssu_spawnlist_bandits.nut`
  - `mod_sellswords/config/ssu_z_spawnlist_enhanced_units.nut`

- Arquebusier gear adjusted
  - `scripts/entity/tactical/humans/ssu_rifleman.nut`

- Take Aim effect now uses the perk icon and has its own mini icon
  - `scripts/skills/effects/ssu_take_aim_effect.nut`
  - `unpacked_brushes/ssu_orientation/mini_skills/ssu_take_aim_mini.png`


-----------------------------------------------------------------------------------------------------

## 9.0.11

- The Rifleman is now called the Arquebusier, the Rifleman's Cap the Arquebusier's Cap and the Matchlock the Arquebus
  - `mod_sellswords/strings.nut`
  - `mod_sellswords/config/ssu_a_global.nut`
  - `mod_sellswords/config/ssu_a_spawn_troops.nut`
  - `mod_sellswords/config/ssu_faction_sellswords.nut`
  - `mod_sellswords/config/ssu_spawnlist_nobles.nut`
  - `mod_sellswords/config/ssu_z_spawnlist_enhanced_units.nut`
  - `mod_sellswords/hooks/config/z_legends_fav_enemies.nut`
  - `scripts/entity/tactical/humans/ssu_rifleman.nut`
  - `scripts/items/legend_helmets/vanity/ssu_riflemans_cap.nut`
  - `scripts/items/weapons/ssu_matchlock.nut`
  - `scripts/items/weapons/named/ssu_named_matchlock.nut`
  - `gfx/ui/orientation/ssu_arquebusier_orientation.png`
  - `gfx/ui/items/helmets/ssu_inventory_arquebusiers_cap.png`
  - `gfx/ui/items/weapons/ranged/ssu_arquebus.png`
  - `gfx/ui/items/weapons/ranged/ssu_arquebus_70x70.png`
  - `gfx/ui/items/weapons/ranged/ssu_arquebus_named_01.png`
  - `gfx/ui/items/weapons/ranged/ssu_arquebus_named_01_70x70.png`
  - `gfx/ui/items/weapons/ranged/ssu_arquebus_named_02.png`
  - `gfx/ui/items/weapons/ranged/ssu_arquebus_named_02_70x70.png`
  - `unpacked_brushes/ssu_orientation/enemy_icons/ss_arquebusier.png`
  - `unpacked_brushes/ssu_orientation/metadata.xml`
  - `unpacked_brushes/ssu_equipment/entity/helmets/bust_arquebusiers_cap.png`
  - `unpacked_brushes/ssu_equipment/entity/helmets/bust_arquebusiers_cap_damaged.png`
  - `unpacked_brushes/ssu_equipment/entity/helmets/bust_arquebusiers_cap_dead.png`
  - `unpacked_brushes/ssu_equipment/metadata.xml`
  - `unpacked_brushes/ssu_weapons/weapon/icon_arquebus.png`
  - `unpacked_brushes/ssu_weapons/weapon/icon_arquebus_named_01.png`
  - `unpacked_brushes/ssu_weapons/weapon/icon_arquebus_named_02.png`
  - `unpacked_brushes/ssu_weapons/metadata.xml`


-----------------------------------------------------------------------------------------------------

## 9.0.10

- Adjusted the Firearm spawnlists
  - `mod_sellswords/hooks/entity/world/settlements/buildings/alchemist_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/weaponsmith_oriental_building.nut`

- Added the Rifleman, a noble ranged unit armed with a Matchlock
  - `scripts/entity/tactical/humans/ssu_rifleman.nut`
  - `gfx/ui/orientation/ssu_rifleman_orientation.png`
  - `unpacked_brushes/ssu_orientation/enemy_icons/ss_rifleman.png`
  - `unpacked_brushes/ssu_orientation/metadata.xml`
  - `scripts/items/legend_helmets/vanity/ssu_riflemans_cap.nut`
  - `gfx/ui/items/helmets/ssu_inventory_riflemans_cap.png`
  - `unpacked_brushes/ssu_equipment/entity/helmets/bust_riflemans_cap.png`
  - `unpacked_brushes/ssu_equipment/entity/helmets/bust_riflemans_cap_damaged.png`
  - `unpacked_brushes/ssu_equipment/entity/helmets/bust_riflemans_cap_dead.png`
  - `unpacked_brushes/ssu_equipment/metadata.xml`
  - `mod_sellswords/hooks/entity/tactical/humans/gunner.nut`
  - `mod_sellswords/config/ssu_a_global.nut`
  - `mod_sellswords/config/ssu_a_spawn_troops.nut`
  - `mod_sellswords/config/ssu_faction_sellswords.nut`
  - `mod_sellswords/config/ssu_spawnlist_nobles.nut`
  - `mod_sellswords/config/ssu_z_spawnlist_enhanced_units.nut`
  - `mod_sellswords/hooks/config/z_legends_fav_enemies.nut`
  - `mod_sellswords/strings.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.9

- Fixed Take Aim being lost before the next turn when used after waiting by the last character of the round
  - `scripts/skills/effects/ssu_take_aim_effect.nut`

- The Abandoned Village now rewards a Quiver of Phantom Arrows instead of Bloodletter's Reach (we have bleed arrows at home)
  - `mod_sellswords/hooks/events/events/location/abandoned_village_enter_event.nut`
  - `mod_sellswords/strings.nut`

- Fixed Prong, Batter, Crumble, Demolish Armor, and Knock Over only getting their Action Point reduction from Polearm Mastery instead of the mastery of the weapon
  - `mod_sellswords/hooks/skills/actives/batter_skill.nut`
  - `mod_sellswords/hooks/skills/actives/crumble_skill.nut`
  - `mod_sellswords/hooks/skills/actives/demolish_armor_skill.nut`
  - `mod_sellswords/hooks/skills/actives/knock_over_skill.nut`
  - `mod_sellswords/hooks/skills/actives/prong_skill.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.8

- SSU weapons now have the extra skills Legends gives to their weapon type
  - `scripts/items/weapons/barbarians/ssu_war_axe.nut`
  - `scripts/items/weapons/named/ssu_named_orc_axe_infantry.nut`
  - `scripts/items/weapons/greenskins/ssu_orc_mace.nut`
  - `scripts/items/weapons/dryad/ssu_dryad_cleaver.nut`
  - `scripts/items/weapons/special/ssu_legendary_cleaver.nut`
  - `scripts/items/weapons/named/ssu_named_orc_mace_2h.nut`
  - `scripts/items/weapons/named/ssu_named_orc_hammer_2h.nut`
  - `scripts/items/weapons/special/ssu_legendary_hammer.nut`
  - `scripts/items/weapons/special/ssu_legendary_axe.nut`
  - `scripts/items/weapons/greenskins/ssu_orc_sword.nut`
  - `scripts/items/weapons/named/ssu_named_orc_sword_2h.nut`
  - `scripts/items/weapons/special/ssu_legendary_sword.nut`
  - `scripts/items/weapons/ssu_kriegsmesser.nut`
  - `scripts/items/weapons/named/ssu_named_bastardsword.nut`
  - `scripts/items/weapons/named/ssu_named_orc_sword_1h.nut`
  - `scripts/items/weapons/dryad/ssu_dryad_spear.nut`
  - `scripts/items/weapons/greenskins/ssu_orc_spear.nut`
  - `scripts/items/weapons/named/ssu_named_katar.nut`
  - `scripts/items/weapons/special/ssu_legendary_dagger.nut`
  - `scripts/items/weapons/dryad/ssu_dryad_bow.nut`
  - `scripts/items/weapons/dryad/ssu_dryad_staff.nut`
  - `scripts/items/weapons/greenskins/ssu_orc_staff.nut`
  - `scripts/items/weapons/named/ssu_named_staff.nut`
  - `scripts/items/weapons/ssu_polehammer.nut`
  - `scripts/items/weapons/ssu_swordlance.nut`
  - `scripts/items/weapons/ssu_advancedfirelance.nut`

- Skullsplitter now also improves Cull
  - `scripts/skills/perks/perk_ssu_hack_spm.nut`
  - `mod_sellswords/strings.nut`

- Added a Flintlock Pistol (non-brace version)
  - `scripts/items/weapons/ssu_flintlock.nut`
  - `scripts/skills/actives/ssu_fire_shot.nut`
  - `scripts/skills/actives/ssu_take_aim.nut`
  - `scripts/items/ammo/ssu_tungsten_shot.nut`
  - `mod_sellswords/config/ssu_firearms.nut`
  - `mod_sellswords/hooks/skills/actives/reload_handgonne_skill.nut`
  - `mod_sellswords/hooks/items/ammo/large_powder_bag.nut`
  - `mod_sellswords/hooks/items/item_container.nut`
  - `mod_sellswords/hooks/skills/actives/legend_double_swing_skill.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/weaponsmith_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/weaponsmith_oriental_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/alchemist_building.nut`
  - `unpacked_brushes/ssu_weapons/metadata.xml`
  - `mod_sellswords/strings.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.7

- Dual wielded weapons are now held side by side in the inventory portrait like they are in battle
  - `mod_sellswords/config/ssu_dual_wield.nut`
  - `mod_sellswords/hooks/entity/tactical/actor.nut`

- Weapons that are lowered by Reach Advantage now look normal
  - `mod_sellswords/config/ssu_weapon_pivot.nut`
  - `mod_sellswords/hooks/entity/tactical/actor.nut`

- The legendary weapons are no longer called one of the seven legendary weapons, each is now the weapon of legend for its type, e.g. Winter's Touch is the Axe of Legend
  - `mod_sellswords/strings.nut`

- Added the Censer of the Diviner as the Flail of Legend. It replaces the vanilla Miasma Flail as the reward for defeating the Grand Diviner, and its wielder is healed by miasma instead of being harmed by it. The vanilla events about the flail fire for it too
  - `scripts/items/weapons/special/ssu_legendary_flail.nut`
  - `mod_sellswords/hooks/events/events/location/artifact_reliquary_enter_event.nut`
  - `mod_sellswords/hooks/events/events/miasma_flail_events.nut`
  - `mod_sellswords/hooks/config/tactical_entity_common.nut`
  - `mod_sellswords/strings.nut`

- Matchlocks Updated is now integrated into SSU
  - `scripts/items/weapons/ssu_matchlock.nut`
  - `scripts/items/weapons/named/ssu_named_matchlock.nut`
  - `scripts/items/weapons/ssu_flintlocks.nut`
  - `scripts/items/ammo/ssu_lead_shot.nut`
  - `scripts/items/ammo/ssu_tungsten_shot.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/gunner.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/weaponsmith_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/weaponsmith_oriental_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/alchemist_building.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_attack_handgonne.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_engage_ranged.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_attack_default.nut`
  - `mod_sellswords/hooks/ai/tactical/agents/military_gunner_agent.nut`
  - `mod_sellswords/hooks/ai/tactical/agents/legend_manhunter_ranged_agent.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_manhunter_veteran_ranged.nut`
  - `scripts/!mods_preload/mod_sellswords.nut`
  - `unpacked_brushes/ssu_weapons/metadata.xml`
  - `unpacked_brushes/ssu_orientation/metadata.xml`
  - `mod_sellswords/strings.nut`

- Firearms now change with the ammo they are loaded from, so you get different skills with Grapeshot than regular Shot
  - `mod_sellswords/config/ssu_firearms.nut`
  - `scripts/skills/actives/ssu_fire_shot.nut`
  - `scripts/skills/actives/ssu_fire_shell.nut`
  - `mod_sellswords/hooks/skills/actives/fire_handgonne_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_line_them_up_skill.nut`
  - `mod_sellswords/hooks/skills/actives/reload_handgonne_skill.nut`
  - `mod_sellswords/hooks/items/ammo/ammo.nut`
  - `mod_sellswords/hooks/items/weapons/oriental/handgonne.nut`
  - `mod_sellswords/hooks/items/weapons/named/named_handgonne.nut`
  - `mod_sellswords/strings.nut`

- The Brace of Flintlocks got a small rework into a viable continued-use weapon
  - `scripts/items/weapons/ssu_flintlocks.nut`
  - `scripts/skills/actives/ssu_rapid_shots.nut`
  - `mod_sellswords/hooks/skills/actives/reload_handgonne_skill.nut`

- Added the Firearm perk tree with Take Aim, Firearm Mastery, Heightened Reflexes and Keen Eyesight
  - `scripts/skills/perks/perk_ssu_take_aim.nut`
  - `scripts/skills/perks/perk_ssu_mastery_firearm.nut`
  - `scripts/skills/actives/ssu_take_aim.nut`
  - `scripts/skills/effects/ssu_take_aim_effect.nut`
  - `mod_sellswords/config/ssu_firearms.nut`
  - `mod_sellswords/config/ssu_y_perk_defs.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_weapons.nut`
  - `mod_sellswords/hooks_bdplus/bdp_background_perks.nut`
  - `mod_sellswords/hooks/ambitions/ranged_mastery_ambition.nut`
  - `mod_sellswords/strings.nut`

- Ballistics no longer gives Handgonnes +1 range, and Barrage now Shellshocks on headshots with every Firearm skill
  - `mod_sellswords/hooks/skills/perks/perk_legend_ballistics.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_barrage.nut`
  - `mod_sellswords/strings.nut`

- Reworked the vanilla Firearm ammo. The Powder Bag is now the Grapeshot Bag and the Large Powder Bag is the Dense Fragmentation Bag
  - `mod_sellswords/hooks/items/ammo/powder_bag.nut`
  - `mod_sellswords/hooks/items/ammo/large_powder_bag.nut`
  - `mod_sellswords/hooks/items/weapons/weapon.nut`
  - `scripts/items/ammo/ssu_lead_shot.nut`
  - `scripts/items/ammo/ssu_tungsten_shot.nut`
  - `mod_sellswords/config/ssu_firearms.nut`
  - `mod_sellswords/strings.nut`

- The Dense Fragmentation Bag recipe now costs 1250 crowns, and Tungsten Shot can be crafted with the same recipe
  - `mod_sellswords/hooks/config/blueprints.nut`
  - `mod_sellswords/config/ssu_z_blueprint_defs.nut`
  - `scripts/crafting/blueprints/ssu_tungsten_shot_blueprint.nut`

- The named staff from Magic Concepts now follows the SSU staff changes, with 25-35 damage, 90% armor ignore and Staff Sweep
  - `mod_sellswords/hooks/items/weapons/named/nggh_mod_named_staff.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.6

- Fixed the hire screen not opening when a Lorekeeper undead recruit was in town, their hidden hiring data (talent order, trait rolls, attribute bias) is now filled in like normal recruits
  - `scripts/entity/tactical/ssu_necro_undead_player.nut`
  - `scripts/entity/tactical/ssu_necro_ghost_player.nut`
  - `scripts/entity/tactical/ssu_necro_boss_undead_player.nut`

- Fixed the Kriegsgeist legendary location fight not loading
  - `scripts/entity/tactical/enemies/ssu_necro_ghost_praetorian_boss.nut`
  - `scripts/entity/tactical/enemies/ssu_necro_ghost_praetorian_boss_fragment.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.5

- Fixed Dryad enemies getting human female heads when they rolled as female
  - `scripts/entity/tactical/enemies/ssu_dryad_enemy_*.nut` (archer, boss, grunt, shaman, tamer, warrior)

- Champion Barbarian Blacksmiths now carry a named two-handed hammer or axe instead of a plain Blacksmith's Hammer
  - `scripts/entity/tactical/humans/ssu_barbblacksmith.nut`

- Staffs now ignore 90% of armor. Staff Bash, Staff Daze, and Staff Sweep now actually update to use the staff's value (whoops)
  - `mod_sellswords/hooks/skills/actives/bash.nut`
  - `mod_sellswords/hooks/skills/actives/knock_out.nut`
  - `mod_sellswords/hooks/items/weapons/legend_staff.nut`
  - `mod_sellswords/hooks/items/weapons/legend_tipstaff.nut`
  - `mod_sellswords/hooks/items/weapons/legend_mystic_staff.nut`
  - `mod_sellswords/hooks/items/weapons/legend_staff_vala.nut`
  - `scripts/items/weapons/named/ssu_named_staff.nut`
  - `scripts/items/weapons/dryad/ssu_dryad_staff.nut`
  - `scripts/skills/actives/ssu_staff_sweep.nut`

- Goblin Staff, Named Goblin Staff, and Named Vala's Staff also ignore 90% of armor now
  - `mod_sellswords/hooks/items/weapons/greenskins/goblin_staff.nut`
  - `mod_sellswords/hooks/items/weapons/named/legend_named_goblin_staff.nut` (new)
  - `mod_sellswords/hooks/items/weapons/named/legend_named_staff_vala.nut` (new)


-----------------------------------------------------------------------------------------------------

## 9.0.4

- Light Armor Mastery and Nimble now give their full bonus up to 15 armor weight and nothing from 20 (the start of Medium); Light Armor Mastery reduces Fatigue costs by 25% as its text says (was 26%)
  - `scripts/skills/perks/perk_ssu_armor_mastery_light.nut`
  - `mod_sellswords/hooks/skills/perks/perk_nimble.nut`
  - `mod_sellswords/hooks/config/strings.nut`
  - `mod_sellswords/strings.nut`

- Fixed a crash from the Unpredictible Attacker follow-up attack, it is now scheduled like the Legends follow-up attacks
  - `scripts/skills/perks/perk_ssu_meleeskill.nut`
  - `mod_sellswords/strings.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.3

- Lithe now works at 20 to 40 armor weight like in Legends (was 25 to 35), tooltip updated
  - `mod_sellswords/hooks/skills/perks/perk_legend_lithe.nut`
  - `mod_sellswords/strings.nut`

- Armor weight thresholds now match Legends (Light 15 or under, Medium 20 to 40, Heavy 41+)
  - `scripts/skills/effects/ssu_armor_fatigue_recovery_effect.nut`
  - `mod_sellswords/hooks/skills/actives/footwork.nut`
  - `mod_sellswords/strings.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.2

- Staggered, Distracted, Insect Swarm and Netted tooltips now show the real SSU numbers (weaker with Hold Out, -45% Block when netted)
  - `mod_sellswords/hooks/skills/effects/staggered_effect.nut`
  - `mod_sellswords/hooks/skills/effects/distracted_effect.nut`
  - `mod_sellswords/hooks/skills/effects/insect_swarm_effect.nut`
  - `mod_sellswords/strings.nut`

- Total Cover no longer grants additional Block from your shield, it only shares 50% of your Block with adjacent allies
  - `scripts/skills/perks/perk_ssu_totalcover.nut`
  - `mod_sellswords/strings.nut`

- Fixed the Noble and Trader origins failing to start, their commanders used background names Legends no longer has
  - `mod_sellswords/hooks/scenarios/world/legends_noble_scenario.nut`
  - `mod_sellswords/hooks/scenarios/world/trader_scenario.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.1

- Fixed barbarian roamers and undead ambushers not spawning, Legends changed its distance scaling call
  - `mod_sellswords/hooks/factions/actions/send_barbarian_roamers_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_undead_ambushers_action.nut`

- Retaliation (the mace skill, was Return Favor) now shows the SSU odds in its tooltips: 10% Stunned, 40% Dazed, 25% Staggered
  - `mod_sellswords/hooks/skills/actives/return_favor.nut`
  - `mod_sellswords/hooks/skills/effects/legend_return_favor_effect.nut`
  - `mod_sellswords/strings.nut`

- Removed the Not So Lone Wolf origin (you can now hire with the regular Lonewolf origin so it's not needed)
  - `scripts/scenarios/world/ssu_lone_wolf_easy_scenario.nut` (deleted)
  - `mod_sellswords/config/ssu_scenarios.nut`
  - `mod_sellswords/strings.nut`
  - `mod_sellswords/hooks/entity/world/player_party.nut`
  - `mod_sellswords/hooks/events/events/dlc4/lone_wolf_origin_squire_event.nut`
  - `mod_sellswords/hooks/events/events/legends/scenario/lone_wolf/legend_lonewolf_companion_berserker_event.nut`
  - `mod_sellswords/hooks/events/events/legends/scenario/lone_wolf/legend_lonewolf_companion_blacksmith_event.nut`
  - `mod_sellswords/hooks/events/events/legends/scenario/lone_wolf/legend_lonewolf_companion_caravan_event.nut`
  - `mod_sellswords/hooks/events/events/legends/scenario/lone_wolf/legend_lonewolf_companion_melee_event.nut`
  - `mod_sellswords/hooks/events/events/legends/scenario/lone_wolf/legend_lonewolf_companion_ranged_event.nut`


-----------------------------------------------------------------------------------------------------

## 9.0.0

- Now requires Legends 20.0.0
  - `scripts/!mods_preload/mod_sellswords.nut`

- Removed PTR compatibility checks completely
  - `mod_sellswords/config/z_perks_tree_special_no_ptr.nut`
  - `mod_sellswords/hooks/config/strings.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/bandit_marksman.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/bandit_raider.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/goblin_ambusher.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/goblin_fighter.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/goblin_leader.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/goblin_wolfrider.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_bandit_warlord.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_behemoth.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_elite.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_stollwurm.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_stollwurm_tail.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_vampire_lord.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_berserker.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_warlord.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_warrior.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_warrior_low.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/vampire.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/wolf.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_boss.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/assassin.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_champion.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/bounty_hunter_ranged.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/desert_devil.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/desert_stalker.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/gunner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/hedge_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_archer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_archer_low.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_billman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_crossbow.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_footman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_infantry.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_leader.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_leader_low.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_longbow.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_pikeman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_slayer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_spearman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_spearman_low.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_noble_fencer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_noble_slinger.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_farmhand.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_miner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_monk.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_poacher.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_witchhunter.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_woodsman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/master_archer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/mercenary_ranged.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/militia_veteran.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_arbalester.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_greatsword.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_sergeant.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/oathbringer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/swordmaster.nut`
  - `mod_sellswords/hooks/entity/world/player_party.nut`
  - `mod_sellswords/hooks/hooks_dogs.nut`
  - `mod_sellswords/hooks/hooks_humans.nut`
  - `mod_sellswords/hooks/items/weapons/legend_mystic_staff.nut`
  - `mod_sellswords/hooks/items/weapons/legend_staff.nut`
  - `mod_sellswords/hooks/items/weapons/legend_staff_vala.nut`
  - `mod_sellswords/hooks/items/weapons/legend_swordstaff.nut`
  - `mod_sellswords/hooks/items/weapons/legend_tipstaff.nut`
  - `mod_sellswords/hooks/items/weapons/named/legend_named_swordstaff.nut`
  - `mod_sellswords/hooks/items/weapons/weapon.nut`
  - `mod_sellswords/hooks/skills/actives/aimed_shot.nut`
  - `mod_sellswords/hooks/skills/actives/ignite_firelance_skill.nut`
  - `mod_sellswords/hooks/skills/actives/knock_out.nut`
  - `mod_sellswords/hooks/skills/actives/knock_over_skill.nut`
  - `mod_sellswords/hooks/skills/effects/bleeding_effect.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_last_stand.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_lithe.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_muscularity.nut`
  - `mod_sellswords/hooks/skills/traits/huge_trait.nut`
  - `mod_sellswords/hooks_breditor/scripts/ssu_breditor_patch.nut`
  - `mod_sellswords/load.nut`
  - `scripts/entity/tactical/enemies/crConqueror.nut`
  - `scripts/entity/tactical/enemies/crDeathknight.nut`
  - `scripts/entity/tactical/enemies/crFallenbetrayer.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider00.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider01.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider02.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider03.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider04.nut`
  - `scripts/entity/tactical/enemies/crGoblinwarrior.nut`
  - `scripts/entity/tactical/enemies/crOrcGrunt.nut`
  - `scripts/entity/tactical/enemies/crOrcPackleader.nut`
  - `scripts/entity/tactical/enemies/crOrcPillager.nut`
  - `scripts/entity/tactical/enemies/crOrcVanguard.nut`
  - `scripts/entity/tactical/enemies/crOrcWarlock.nut`
  - `scripts/entity/tactical/enemies/crSkeleton.nut`
  - `scripts/entity/tactical/enemies/crSkeleton_pol.nut`
  - `scripts/entity/tactical/enemies/crZombieArbalester.nut`
  - `scripts/entity/tactical/enemies/crZombieBillman.nut`
  - `scripts/entity/tactical/enemies/crZombieFootman.nut`
  - `scripts/entity/tactical/enemies/crZombieZweihander.nut`
  - `scripts/entity/tactical/enemies/crZombieswordmaster.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_archer.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_boss.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_grunt.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_shaman.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_tamer.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_warrior.nut`
  - `scripts/entity/tactical/humans/Solemner.nut`
  - `scripts/entity/tactical/humans/crAbjectfighter.nut`
  - `scripts/entity/tactical/humans/crAbjectgladiator.nut`
  - `scripts/entity/tactical/humans/crAbjectgladiator02.nut`
  - `scripts/entity/tactical/humans/crArbalester_guest.nut`
  - `scripts/entity/tactical/humans/crBanditArbalester.nut`
  - `scripts/entity/tactical/humans/crBanditBillman.nut`
  - `scripts/entity/tactical/humans/crBanditFootman.nut`
  - `scripts/entity/tactical/humans/crBanditSergeant.nut`
  - `scripts/entity/tactical/humans/crBanditZweihander.nut`
  - `scripts/entity/tactical/humans/crBanditleaderwolf.nut`
  - `scripts/entity/tactical/humans/crBarbarianArbalester.nut`
  - `scripts/entity/tactical/humans/crBarbarianBillman.nut`
  - `scripts/entity/tactical/humans/crBarbarianChampionhigh.nut`
  - `scripts/entity/tactical/humans/crBarbarianFootman.nut`
  - `scripts/entity/tactical/humans/crBarbarianKing.nut`
  - `scripts/entity/tactical/humans/crBarbarianSergeant.nut`
  - `scripts/entity/tactical/humans/crBarbarianZerker_High.nut`
  - `scripts/entity/tactical/humans/crBarbarianZerker_Low.nut`
  - `scripts/entity/tactical/humans/crBarbarianZweihander.nut`
  - `scripts/entity/tactical/humans/crBarbblacksmith.nut`
  - `scripts/entity/tactical/humans/crBarbhunter.nut`
  - `scripts/entity/tactical/humans/crBaron.nut`
  - `scripts/entity/tactical/humans/crBaron02.nut`
  - `scripts/entity/tactical/humans/crBillman_guest.nut`
  - `scripts/entity/tactical/humans/crConscript.nut`
  - `scripts/entity/tactical/humans/crDesperado.nut`
  - `scripts/entity/tactical/humans/crDesperado_High.nut`
  - `scripts/entity/tactical/humans/crDesperado_Low.nut`
  - `scripts/entity/tactical/humans/crDesperado_Weak.nut`
  - `scripts/entity/tactical/humans/crFootman_guest.nut`
  - `scripts/entity/tactical/humans/crGuardsman.nut`
  - `scripts/entity/tactical/humans/crGuardsman_pol.nut`
  - `scripts/entity/tactical/humans/crHashshashin.nut`
  - `scripts/entity/tactical/humans/crHashshashin_High.nut`
  - `scripts/entity/tactical/humans/crHashshashin_Low.nut`
  - `scripts/entity/tactical/humans/crHedgeKnight.nut`
  - `scripts/entity/tactical/humans/crHonoraryknight.nut`
  - `scripts/entity/tactical/humans/crImmortal.nut`
  - `scripts/entity/tactical/humans/crInfantry.nut`
  - `scripts/entity/tactical/humans/crKnight.nut`
  - `scripts/entity/tactical/humans/crKnight_guest.nut`
  - `scripts/entity/tactical/humans/crKnightcommander.nut`
  - `scripts/entity/tactical/humans/crLindwurm_slayer.nut`
  - `scripts/entity/tactical/humans/crManhunter.nut`
  - `scripts/entity/tactical/humans/crMercenary.nut`
  - `scripts/entity/tactical/humans/crNomadArbalester.nut`
  - `scripts/entity/tactical/humans/crNomadBillman.nut`
  - `scripts/entity/tactical/humans/crNomadFootman.nut`
  - `scripts/entity/tactical/humans/crNomadScavenger.nut`
  - `scripts/entity/tactical/humans/crNomadSergeant.nut`
  - `scripts/entity/tactical/humans/crNomadZweihander.nut`
  - `scripts/entity/tactical/humans/crOathbringer.nut`
  - `scripts/entity/tactical/humans/crOutlander.nut`
  - `scripts/entity/tactical/humans/crPaladin_guest.nut`
  - `scripts/entity/tactical/humans/crPeasantblacksmith.nut`
  - `scripts/entity/tactical/humans/crPeasantbutcher.nut`
  - `scripts/entity/tactical/humans/crPeasantgravedigger.nut`
  - `scripts/entity/tactical/humans/crPeasantherbalist.nut`
  - `scripts/entity/tactical/humans/crPeasantjuggler.nut`
  - `scripts/entity/tactical/humans/crPeasantkiller.nut`
  - `scripts/entity/tactical/humans/crRetiredsoldier.nut`
  - `scripts/entity/tactical/humans/crRetiredsoldierpol.nut`
  - `scripts/entity/tactical/humans/crSellsword.nut`
  - `scripts/entity/tactical/humans/crSellsword_Banner.nut`
  - `scripts/entity/tactical/humans/crSellsword_Elite.nut`
  - `scripts/entity/tactical/humans/crSellsword_Lieutenant.nut`
  - `scripts/entity/tactical/humans/crSellsword_Polearm.nut`
  - `scripts/entity/tactical/humans/crSellsword_Ranger.nut`
  - `scripts/entity/tactical/humans/crSellsword_Sergeant.nut`
  - `scripts/entity/tactical/humans/crSellsword_Tank.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Polearm.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Ranger.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Tank.nut`
  - `scripts/entity/tactical/humans/crSergeant_guest.nut`
  - `scripts/entity/tactical/humans/crSlaveowner.nut`
  - `scripts/entity/tactical/humans/crSlayer.nut`
  - `scripts/entity/tactical/humans/crSquire.nut`
  - `scripts/entity/tactical/humans/crSquireFencer.nut`
  - `scripts/entity/tactical/humans/crSquireLow.nut`
  - `scripts/entity/tactical/humans/crSquire_guest.nut`
  - `scripts/entity/tactical/humans/crSquire_normal.nut`
  - `scripts/entity/tactical/humans/crStandardBearer_guest.nut`
  - `scripts/entity/tactical/humans/crWarden.nut`
  - `scripts/entity/tactical/humans/crZweihander_guest.nut`
  - `scripts/events/events/cr_companion_event.nut`
  - `scripts/items/weapons/greenskins/cr_goblin_axe.nut`
  - `scripts/scenarios/world/lone_wolf_easy_scenario.nut`
  - `scripts/skills/actives/throw_net_free.nut`
  - `scripts/skills/backgrounds/crsellsword_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_archer_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_avatar_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_grunt_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_shaman_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_tamer_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_warrior_background.nut`
  - `scripts/skills/perks/perk_crHonorheritage.nut`
  - `scripts/skills/perks/perk_crReachadvantage.nut`

- Removed Magic Concept compatibility and the PTR and Magic Concept breditor add-ons
  - `scripts/entity/tactical/enemies/dryad_lindy.nut`
  - `scripts/entity/tactical/enemies/dryad_snake.nut`
  - `scripts/entity/tactical/enemies/dryad_wolf.nut`
  - `mod_sellswords/load.nut`
  - `mod_sellswords/hooks_breditor/scripts/ssu_breditor_patch.nut`
  - `scripts/!mods_preload/mod_sellswords.nut`
  - `ui/mods/mod_nggh_breditor_add_on.js` (deleted)
  - `ui/mods/mod_ptr_and_nggh_breditor_add_on.js` (deleted)
  - `ui/mods/mod_ptr_breditor_add_on.js` (deleted)

- Fixed the breditor check cause the Legends build of breditor registers under a versioned id
  - `scripts/!mods_preload/mod_sellswords.nut`

- Removed scripts that nothing references, plus the two hooks that only checked for them
  - `mod_sellswords/hooks/skills/actives/adrenaline_skill.nut` (deleted)
  - `scripts/ai/tactical/agents/crSellsword_agent.nut` (deleted)
  - `scripts/ai/tactical/agents/crWarden_agent.nut` (deleted)
  - `scripts/ai/tactical/agents/s_bounty_hunter_melee_agent.nut` (deleted)
  - `scripts/entity/tactical/humans/crMercenaryranged.nut` (deleted)
  - `scripts/entity/tactical/humans/crStandardbearer.nut` (deleted)
  - `scripts/factions/dryad_faction.nut` (deleted)
  - `scripts/skills/actives/cr_delay.nut` (deleted)
  - `scripts/skills/actives/crcleave.nut` (deleted)
  - `scripts/skills/actives/mod_ghost_depossess.nut` (deleted)
  - `scripts/skills/actives/prepare_hook_skill.nut` (deleted)
  - `scripts/skills/actives/puncture_low.nut` (deleted)
  - `scripts/skills/actives/throw_acid_flask_focus.nut` (deleted)
  - `scripts/skills/actives/throw_acid_flask_focus_02.nut` (deleted)
  - `scripts/skills/actives/throw_acid_flask_pro.nut` (deleted)
  - `scripts/skills/actives/throw_acid_flask_pro_02.nut` (deleted)
  - `scripts/skills/actives/throw_holy_water_focus.nut` (deleted)
  - `scripts/skills/actives/throw_holy_water_pro.nut` (deleted)
  - `scripts/skills/actives/ttaunt.nut` (deleted)
  - `scripts/skills/effects/cr_bag_effect.nut` (deleted)
  - `scripts/skills/effects/cr_delay_buff_effect.nut` (deleted)
  - `scripts/skills/effects/cr_delay_debuff_effect.nut` (deleted)
  - `scripts/skills/effects/cr_fragile_effect.nut` (deleted)
  - `scripts/skills/effects/cr_sword_butcher_effect.nut` (deleted)
  - `scripts/skills/effects/cr_sword_jugg_effect.nut` (deleted)
  - `scripts/skills/effects/cr_sword_precise_effect.nut` (deleted)
  - `scripts/skills/effects/crancientpraetoriani_potion_effect.nut` (deleted)
  - `scripts/skills/effects/crbear_potion_effect.nut` (deleted)
  - `scripts/skills/effects/crbone_plating_effect.nut` (deleted)
  - `scripts/skills/effects/crbonebreaker_effect.nut` (deleted)
  - `scripts/skills/effects/crconqueror_potion_effect.nut` (deleted)
  - `scripts/skills/effects/crdemonalp_potion_effect.nut` (deleted)
  - `scripts/skills/effects/crdemonhound_potion_effect.nut` (deleted)
  - `scripts/skills/effects/crfallenbetrayer_potion_effect.nut` (deleted)
  - `scripts/skills/effects/crgreenschrat_potion_effect.nut` (deleted)
  - `scripts/skills/effects/crleaderhexe_potion_effect.nut` (deleted)
  - `scripts/skills/effects/crnecrosavantlord_potion_effect.nut` (deleted)
  - `scripts/skills/effects/crorcbehemoth_potion_effect.nut` (deleted)
  - `scripts/skills/effects/crorcelite_potion_effect.nut` (deleted)
  - `scripts/skills/effects/crreadbackwebknecht_potion_effect.nut` (deleted)
  - `scripts/skills/effects/crrockunhold_potion_effect.nut` (deleted)
  - `scripts/skills/effects/crskinnachzehrer_potion_effect.nut` (deleted)
  - `scripts/skills/effects/crstollwurm_potion_effect.nut` (deleted)
  - `scripts/skills/effects/crwhitedirewolf_potion_effect.nut` (deleted)
  - `scripts/skills/effects/crzombieswordmaster_potion_effect.nut` (deleted)
  - `scripts/skills/effects/fake_bleeding_effect.nut` (deleted)
  - `scripts/skills/effects/fangxuezhe_effect.nut` (deleted)
  - `scripts/skills/effects/hook_prepared_effect.nut` (deleted)
  - `scripts/skills/effects/legend_heartwood_sap_effect.nut` (deleted)
  - `scripts/skills/effects/legend_holding_the_line.nut` (deleted)
  - `scripts/skills/effects/mod_ghost_possessed_player_effect.nut` (deleted)
  - `scripts/skills/effects/ptr_exhausted_effect_severe.nut` (deleted)
  - `scripts/skills/effects/ptr_fresh_and_furious_effect.nut` (deleted)
  - `scripts/skills/effects/true_possessed_undead_effect.nut` (deleted)
  - `scripts/skills/effects/true_possessing_undead_effect.nut` (deleted)
  - `scripts/skills/injury_permanent/weakened_post_resurrected.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/legend_baffled_effect.nut`

- Removed images that nothing references
  - `gfx/skills/ptr_dynamic_duo_active.png` (deleted)
  - `gfx/skills/ptr_dynamic_duo_active_bw.png` (deleted)
  - `gfx/skills/status_effect_doublestrike.png` (deleted)
  - `gfx/skills/status_effect_orcbehemoth.png` (deleted)
  - `gfx/ui/banners/banner_12s11.png` (deleted)
  - `gfx/ui/banners/banner_dryad_01.png` (deleted)
  - `gfx/ui/banners/banner_dryad_02.png` (deleted)
  - `gfx/ui/items/legend_armor/icon_kraken_tabard.png` (deleted)
  - `gfx/ui/items/legend_armor/inventory_kraken_tabard.png` (deleted)
  - `gfx/ui/items/misc/cr_pots.png` (deleted)
  - `gfx/ui/items/weapons/melee/bonehammer_01.png` (deleted)
  - `gfx/ui/items/weapons/melee/bonehammer_01_70x70.png` (deleted)
  - `gfx/ui/orientation/crimmortal_orientation.png` (deleted)
  - `gfx/ui/orientation/orientation_gladitor.png` (deleted)
  - `gfx/ui/orientation/ss17.png` (deleted)
  - `gfx/ui/orientation/ss18.png` (deleted)
  - `gfx/ui/orientation/ss19.png` (deleted)
  - `gfx/ui/perks/legend_vala_spiritual_bond_sw.png` (deleted)

- Removed commented-out code
  - `mod_sellswords/config/chiru_helmets.nut`
  - `mod_sellswords/config/faction_sellswords.nut`
  - `mod_sellswords/hook_helper.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_break_free.nut`
  - `mod_sellswords/hooks/config/strings.nut`
  - `mod_sellswords/hooks/config/world_entity_common.nut`
  - `mod_sellswords/hooks/config/z_legends_fav_enemies.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/goblin_wolfrider.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_demon_hound.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_young.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_noble_fencer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_farmhand.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_miner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_woodsman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_sergeant.nut`
  - `mod_sellswords/hooks/events/events/special/ambition_fulfilled_event.nut`
  - `mod_sellswords/hooks/scenarios/world/legends_noble_scenario.nut`
  - `mod_sellswords/hooks/scenarios/world/trader_scenario.nut`
  - `mod_sellswords/hooks/skills/actives/bandage_ally_skill.nut`
  - `mod_sellswords/hooks/skills/actives/chop.nut`
  - `mod_sellswords/hooks/skills/actives/legend_choke_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_field_treats_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_piercing_bolt_skill.nut`
  - `mod_sellswords/hooks/skills/actives/slash.nut`
  - `mod_sellswords/hooks/skills/actives/strike_skill.nut`
  - `mod_sellswords/hooks/skills/backgrounds/anatomist_background.nut`
  - `mod_sellswords/hooks/skills/effects/legend_grappled_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_hexe_ichor_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/stunned_effect.nut`
  - `scripts/!mods_preload/mod_sellswords.nut`
  - `scripts/ai/tactical/behaviors/ai_ghost_possess.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider03.nut`
  - `scripts/entity/tactical/enemies/crZombieFootman.nut`
  - `scripts/entity/tactical/enemies/ghost_praetorian_boss.nut`
  - `scripts/entity/tactical/humans/Solemner.nut`
  - `scripts/entity/tactical/humans/crBanditBillman.nut`
  - `scripts/entity/tactical/humans/crBanditFootman.nut`
  - `scripts/entity/tactical/humans/crBanditleaderwolf.nut`
  - `scripts/entity/tactical/humans/crBarbarianBillman.nut`
  - `scripts/entity/tactical/humans/crBarbarianFootman.nut`
  - `scripts/entity/tactical/humans/crHedgeKnight.nut`
  - `scripts/entity/tactical/humans/crInfantry.nut`
  - `scripts/entity/tactical/humans/crKnight.nut`
  - `scripts/entity/tactical/humans/crKnight_guest.nut`
  - `scripts/entity/tactical/humans/crKnightcommander.nut`
  - `scripts/entity/tactical/humans/crMercenary.nut`
  - `scripts/entity/tactical/humans/crNomadFootman.nut`
  - `scripts/entity/tactical/humans/crSellsword_Sergeant.nut`
  - `scripts/entity/tactical/humans/crSellsword_Tank.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Tank.nut`
  - `scripts/entity/tactical/undead_player.nut`
  - `scripts/events/events/cr_swordsambiton_event_2.nut`
  - `scripts/events/events/cr_swordsambiton_event_3.nut`
  - `scripts/events/events/cr_swordsambiton_event_4.nut`
  - `scripts/events/events/cr_swordsambiton_event_5.nut`
  - `scripts/events/events/cr_swordsambiton_event_6.nut`
  - `scripts/events/events/cr_swordsambiton_event_7.nut`
  - `scripts/events/events/crorc_fortress_destroyed_event.nut`
  - `scripts/events/events/kriegsgeist_castle_enter_event.nut`
  - `scripts/events/events/legend_tournament_enter_event.nut`
  - `scripts/factions/contracts/purge_infection_action.nut`
  - `scripts/items/weapons/greenskins/cr_orc_spear.nut`
  - `scripts/items/weapons/named/named_broken_sword.nut`
  - `scripts/scenarios/world/necro_lorekeeper_scenario.nut`
  - `scripts/scenarios/world/sellswords_scenario.nut`
  - `scripts/skills/actives/crstamina_skill.nut`
  - `scripts/skills/backgrounds/necro_ancient_auxiliary.nut`
  - `scripts/skills/backgrounds/necro_ancient_honour_guard.nut`
  - `scripts/skills/backgrounds/necro_ancient_legionary.nut`
  - `scripts/skills/backgrounds/necro_banshee.nut`
  - `scripts/skills/backgrounds/necro_embalmbed_priest.nut`
  - `scripts/skills/backgrounds/necro_embalmbed_slave.nut`
  - `scripts/skills/backgrounds/necro_embalmbed_soldier.nut`
  - `scripts/skills/backgrounds/necro_fallen_hero.nut`
  - `scripts/skills/backgrounds/necro_ghost.nut`
  - `scripts/skills/backgrounds/necro_necrosavant.nut`
  - `scripts/skills/backgrounds/necro_skeledog.nut`
  - `scripts/skills/backgrounds/necro_zombie.nut`
  - `scripts/skills/effects/cr_bandage_effect.nut`
  - `scripts/skills/effects/cr_consecrated_effect.nut`
  - `scripts/skills/effects/cr_houndmaster_effect.nut`
  - `scripts/skills/effects/crfearsome_effect.nut`
  - `scripts/skills/effects/crrapidmarch_effect.nut`
  - `scripts/skills/effects/lorekeeper_skull_spawn_effect.nut`
  - `scripts/skills/effects/ptr_armor_fatigue_recovery_effect.nut`
  - `scripts/skills/perks/perk_crBlockmaster.nut`
  - `scripts/skills/perks/perk_crBlocknormal.nut`
  - `scripts/skills/perks/perk_crBlockskilled.nut`
  - `scripts/skills/perks/perk_crBruiser.nut`
  - `scripts/skills/perks/perk_crGrandslam.nut`
  - `scripts/skills/perks/perk_crTiC.nut`
  - `scripts/skills/perks/perk_crinitiative.nut`
  - `scripts/skills/perks/perk_crmeleedefense.nut`
  - `scripts/skills/perks/perk_skeleton_reconstruction.nut`

- Fixed some items that existed but could never appear
  - `scripts/entity/tactical/humans/crSellswordveteran_Ranger.nut`
  - `mod_sellswords/config/items.nut`
  - `mod_sellswords/config/dryad_armors.nut`
  - `mod_sellswords/config/chiru_helmets.nut`

- Replaced the three broken named weapons with the Legends rusty named weapons (Legends yoinked)
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_chosen.nut`
  - `scripts/entity/tactical/humans/crBarbarianKing.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_attack_default.nut`
  - `scripts/items/weapons/named/named_broken_sword.nut` (deleted)
  - `scripts/items/weapons/named/named_broken_cleaver.nut` (deleted)
  - `scripts/items/weapons/named/named_broken_axe.nut` (deleted)
  - `scripts/skills/actives/canpodajian_01.nut` (deleted)
  - `scripts/skills/actives/serrated_axe.nut` (deleted)
  - `scripts/skills/actives/crdecapitate.nut` (deleted)
  - `scripts/skills/actives/crcudgel_skill.nut` (deleted)
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_attack_knock_out.nut` (deleted)
  - `gfx/ui/items/weapons/melee/canpodajian.png` (deleted)
  - `gfx/ui/items/weapons/melee/canpodajian_70.png` (deleted)
  - `gfx/ui/items/weapons/melee/canpodajian2.png` (deleted)
  - `gfx/ui/items/weapons/melee/canpodajian2_70.png` (deleted)
  - `gfx/ui/items/weapons/melee/juchifu.png` (deleted)
  - `gfx/ui/items/weapons/melee/juchifu_70.png` (deleted)

- Replaced the two named slings with the Legends named northern and nomad slings (Legends yoinked those too)
  - `mod_sellswords/hooks/entity/world/settlements/buildings/weaponsmith_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/weaponsmith_oriental_building.nut`
  - `mod_sellswords/config/items.nut`
  - `scripts/items/weapons/named/named_sling.nut` (deleted)
  - `scripts/items/weapons/named/named_northern_sling.nut` (deleted)
  - `gfx/ui/items/weapons/ranged/cr_sling_01.png` (deleted)
  - `gfx/ui/items/weapons/ranged/cr_sling_01_70x70.png` (deleted)
  - `gfx/ui/items/weapons/ranged/cr_sling_02.png` (deleted)
  - `gfx/ui/items/weapons/ranged/cr_sling_02_70x70.png` (deleted)

- Removed the Balanced Rucksack (Legends yoinked it alr)
  - `mod_sellswords/hooks/entity/world/settlements/buildings/marketplace_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/marketplace_oriental_building.nut`
  - `scripts/items/misc/cr_pack.nut` (deleted)
  - `gfx/ui/items/misc/cr_pack.png` (deleted)

- Removed the some perks (Legends yoinked them alr)
  - `mod_sellswords/config/y_perk_defs.nut`
  - `mod_sellswords/config/strings.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_class.nut`
  - `scripts/skills/perks/perk_crAnchor.nut` (deleted)
  - `scripts/skills/perks/perk_crmeleedefense.nut` (deleted)
  - `scripts/skills/perks/perk_crhybridization.nut` (deleted)
  - `gfx/ui/perks/crAnchor.png` (deleted)
  - `gfx/ui/perks/crAnchor_bw.png` (deleted)
  - `gfx/ui/perks/crmeleedefense.png` (deleted)
  - `gfx/ui/perks/crmeleedefense_bw.png` (deleted)
  - `gfx/ui/perks/crHybridization.png` (deleted)
  - `gfx/ui/perks/crHybridization_bw.png` (deleted)

- Removed the break free override cause it was a preview copy of the Legends version at the time
  - `scripts/skills/actives/break_free_skill.nut` (deleted)

- Mountain and skin armour now use the Legends icons (more yoinkage)
  - `scripts/items/legend_armor/plate/cr_mountain_armor.nut`
  - `scripts/items/legend_armor/plate/cr_named_mountain_armor.nut`
  - `scripts/items/legend_armor/plate/cr_skin_armor.nut`
  - `scripts/items/legend_armor/plate/cr_named_skin_armor.nut`
  - `gfx/ui/items/legend_armor/icon_mountain_armor_00.png` (deleted)
  - `gfx/ui/items/legend_armor/icon_mountain_armor_01.png` (deleted)
  - `gfx/ui/items/legend_armor/icon_skin_armor_00.png` (deleted)
  - `gfx/ui/items/legend_armor/icon_skin_armor_01.png` (deleted)
  - `gfx/ui/items/legend_armor/inventory_mountain_armor_00.png` (deleted)
  - `gfx/ui/items/legend_armor/inventory_mountain_armor_01.png` (deleted)
  - `gfx/ui/items/legend_armor/inventory_skin_armor_00.png` (deleted)
  - `gfx/ui/items/legend_armor/inventory_skin_armor_01.png` (deleted)

- Removed images that overwrote Legends art of the same name
  - `mod_sellswords/config/necro_perk_defs.nut`
  - `gfx/skills/active_101_sw.png` (deleted)
  - `gfx/skills/active_26_sw.png` (deleted)
  - `gfx/skills/active_42_sw.png` (deleted)
  - `gfx/skills/active_99_sw.png` (deleted)
  - `gfx/ui/backgrounds/background_zombie.png` (deleted)
  - `gfx/ui/orientation/orc_elite_orientation.png` (deleted)
  - `gfx/ui/perks/legend_vala_spiritual_bond.png` (deleted)
  - `gfx/ui/perks/legend_vala_warden.png` (deleted)
  - `gfx/ui/perks/legend_vala_warden_sw.png` (deleted)

- Removed copies of vanilla files that were added for some reason
  - `gfx/fonts` (deleted)
  - `gfx/skills/status_effect_139.png` (deleted)
  - `gfx/ui/banners/banner_12.png` (deleted)

- Now requires MSU 1.9.0 and Legends 19.5.0
  - `scripts/!mods_preload/mod_sellswords.nut`

- Perks are now registered through ::Legends.Perks.addPerkDefObjects. Pointed three perk icons at the renamed Legends images
  - `mod_sellswords/config/y_perk_defs.nut`
  - `mod_sellswords/config/necro_perk_defs.nut`
  - `scripts/skills/perks/perk_crParthianshot.nut`
  - `scripts/skills/perks/perk_zombie_infectious_bite.nut`
  - `scripts/skills/perks/perk_zombie_puppet.nut`

- Removed the description overrides for perks that Legends no longer has
  - `mod_sellswords/hooks/config/strings.nut`

- SSU enemies are now added to the new ::Legends.FavoriteEnemy categories. The Ace of Aces reads its enemy list from ::Mod_Sellswords.RangedEnemies
  - `mod_sellswords/hooks/config/z_legends_fav_enemies.nut`
  - `mod_sellswords/hooks/entity/world/location.nut`
  - `scripts/skills/perks/perk_crrangedskill.nut`

- Every background keeps a starting perk, entries whose perk was removed from Legends or turned into a profession now use a replacement perk. Renamed the commander backgrounds and moved the noble and ranger entries to the backgrounds that replaced them. Added entries for the backgrounds that never had one, the file is also now sorted by background name (I'm amazing ik)
  - `mod_sellswords/config/z_background_perks.nut`

- SSU perks are now pushed into the Legends perk trees instead of replacing whole rows, so the Legends layout is kept. Added replacePerkInTree to the hook helper. The SSU summon perks moved to the Legends zombie tree
  - `mod_sellswords/hook_helper.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_defense.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_weapons.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_class.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_magic.nut`
  - `mod_sellswords/config/necro_perk_trees.nut`

- Renamed every armour and helmet layer to the new Legends names
  - `mod_sellswords/config/chiru_armors.nut`
  - `mod_sellswords/config/chiru_helmets.nut`
  - `mod_sellswords/config/items.nut`
  - `mod_sellswords/config/necro_armors.nut`
  - `mod_sellswords/config/tu_armors.nut`
  - `mod_sellswords/config/tu_helmets.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/armorsmith_building.nut`
  - `mod_sellswords/hooks/scenarios/world/anatomists_scenario.nut`
  - `scripts/crafting/blueprints/necro_human_body_blueprint.nut`
  - `scripts/entity/tactical/humans/crBanditleaderwolf.nut`
  - `scripts/entity/tactical/humans/crBarbarianChampionhigh.nut`
  - `scripts/entity/tactical/humans/crHashshashin_High.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Ranger.nut`
  - `scripts/items/legend_helmets/helmets/crfemaleknight_helmet.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_enclave_great_bascinet.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_enclave_venitian_bascinet.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_frogmouth_faceplate.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_great_helm_armet.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_great_helm_armet_heavy.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_great_helm_frogmouth.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_great_helm_frogmouth_heavy.nut`
  - `scripts/skills/backgrounds/necro_embalmbed_slave.nut`

- Bandit Veteran is now the vanilla Marauder and Bandit Warlord is now the Robber Baron
  - `mod_sellswords/config/spawnlist_bandits.nut`
  - `mod_sellswords/config/z_spawnlist_chiruunit.nut`
  - `mod_sellswords/hooks/config/faction_bandits.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_bandit_veteran.nut -> .../mod_sellswords/hooks/entity/tactical/enemies/bandit_marauder.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_bandit_warlord.nut -> .../mod_sellswords/hooks/entity/tactical/enemies/legend_robber_baron.nut`

- Legends blueprints are data now, so the crafted item and cost are changed in the new config file. The blueprint hooks only keep the one in four chance for the named version
  - `mod_sellswords/hooks/config/blueprints.nut` (new)
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/chest/legend_lindwurm_armor_blueprint.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/chest/legend_mountain_armor_blueprint.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/chest/legend_skin_armor_blueprint.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/helmet/legend_mountain_helmet_layered_blueprint.nut -> .../mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/helmet/legend_mountain_helmet_blueprint.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/accessories/legend_dog_blueprint.nut` (deleted)
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/accessories/legend_hound_blueprint.nut` (deleted)
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/food/legend_bread_blueprint.nut` (deleted)

- Moved the hooks to the renamed Legends scripts
  - `mod_sellswords/hooks/skills/backgrounds/legend_crusader_background.nut -> .../mod_sellswords/hooks/skills/backgrounds/legend_commander_crusader_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_ranger_background.nut -> .../mod_sellswords/hooks/skills/backgrounds/legend_warden_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_ranger_commander_background.nut -> .../mod_sellswords/hooks/skills/backgrounds/legend_commander_ranger_background.nut`
  - `mod_sellswords/hooks/skills/traits/legend_rotten_flesh_trait.nut -> .../mod_sellswords/hooks/skills/traits/legend_rotting_flesh_trait.nut`
  - `mod_sellswords/hooks/skills/effects/legend_coordinating_volleys.nut -> .../mod_sellswords/hooks/skills/effects/legend_coordinating_volleys_effect.nut`

- Removed the hooks for scripts that Legends deleted or reworked
  - `mod_sellswords/hooks/items/legend_armor/cloth/legend_gambeson_wolf.nut` (deleted)
  - `mod_sellswords/hooks/items/legend_armor/cloth/legend_knightly_robe.nut` (deleted)
  - `mod_sellswords/hooks/items/legend_armor/cloth/legend_tunic_noble.nut` (deleted)
  - `mod_sellswords/hooks/items/legend_armor/cloth/wanderers_coat.nut` (deleted)
  - `mod_sellswords/hooks/items/weapons/legend_estoc.nut` (deleted)
  - `mod_sellswords/hooks/items/weapons/legend_longsword.nut` (deleted)
  - `mod_sellswords/hooks/items/weapons/legend_parrying_dagger.nut` (deleted)
  - `mod_sellswords/hooks/items/weapons/named/legend_named_blacksmith_hammer.nut` (deleted)
  - `mod_sellswords/hooks/items/weapons/named/legend_named_sickle.nut` (deleted)
  - `mod_sellswords/hooks/scenarios/world/legend_random_3_scenario.nut` (deleted)
  - `mod_sellswords/hooks/skills/legend_favoured_enemy_skill.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_bandage_skill.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_cascade_skill.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_dog_handling_skill.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_dog_master_skill.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_en_garde_skill.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_field_repairs_skill.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_field_treats_skill.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_field_triage_skill.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_fortify_skill.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_hidden_skill.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_hold_the_line.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_possession_skill.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_puncture_parry_dagger_skill.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_raise_undead_skill.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_redback_puncture_skill.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_scythe_cleave_skill.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_sprint_skill_3.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/legend_sprint_skill_5.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/legend_bleed_prepared_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/legend_fortify_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/legend_graze_prepared_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/legend_hexe_ichor_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/legend_lw_relationship_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/legend_pie_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/legend_porridge_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/legend_pudding_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/legend_rations_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/legend_stollwurm_blood_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/legend_veteran_levels_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/perks/perk_legend_barter_greed.nut` (deleted)
  - `mod_sellswords/hooks/skills/perks/perk_legend_lookout.nut` (deleted)
  - `mod_sellswords/hooks/skills/perks/perk_legend_piercing_shot.nut` (deleted)
  - `mod_sellswords/hooks/skills/traits/legend_necromancer_trait.nut` (deleted)
  - `mod_sellswords/hooks/skills/perks/perk_quick_hands.nut` (deleted)
  - `mod_sellswords/hooks/skills/perks/perk_legend_shields_up.nut` (deleted)

- Updated every reference to a renamed or removed Legends script. Estoc, longsword and khopesh are the vanilla weapons now, Double Strike is Flux, the shield specialist perk is Shield Mastery. Poison Immunity and Composure were removed from Legends so those enemies get the immunity directly. Removed the parrying dagger, shield push, sprint and the named peasant tools from enemies. The three named barbarian armours use the named gambeson as their cloth layer
  - `mod_sellswords/config/chiru_armors.nut`
  - `mod_sellswords/config/chiru_helmets.nut`
  - `mod_sellswords/config/necro_armors.nut`
  - `mod_sellswords/config/tu_armors.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/bandit_marauder.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/bandit_raider.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_noble_fencer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_monk.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/swordmaster.nut`
  - `mod_sellswords/hooks/hooks_scenarios.nut`
  - `mod_sellswords/hooks/scenarios/world/cultists_scenario.nut`
  - `mod_sellswords/hooks/skills/actives/legend_choke_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_gruesome_feast_skill.nut`
  - `mod_sellswords/hooks/skills/actives/puncture.nut`
  - `scripts/entity/tactical/enemies/crConqueror.nut`
  - `scripts/entity/tactical/enemies/crDeathknight.nut`
  - `scripts/entity/tactical/enemies/crFallenbetrayer.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider00.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider01.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider02.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider03.nut`
  - `scripts/entity/tactical/enemies/crOrcPackleader.nut`
  - `scripts/entity/tactical/enemies/crSkeleton.nut`
  - `scripts/entity/tactical/enemies/crSkeleton_pol.nut`
  - `scripts/entity/tactical/enemies/crZombieArbalester.nut`
  - `scripts/entity/tactical/enemies/crZombieBillman.nut`
  - `scripts/entity/tactical/enemies/crZombieFootman.nut`
  - `scripts/entity/tactical/enemies/crZombieZweihander.nut`
  - `scripts/entity/tactical/enemies/crZombieswordmaster.nut`
  - `scripts/entity/tactical/enemies/dryad_lindy.nut`
  - `scripts/entity/tactical/enemies/dryad_lindy_tail.nut`
  - `scripts/entity/tactical/enemies/dryad_snake.nut`
  - `scripts/entity/tactical/enemies/dryad_unhold.nut`
  - `scripts/entity/tactical/enemies/dryad_wolf.nut`
  - `scripts/entity/tactical/enemies/ghost_praetorian_boss_fragment.nut`
  - `scripts/entity/tactical/ghost_player.nut`
  - `scripts/entity/tactical/humans/crBanditFootman.nut`
  - `scripts/entity/tactical/humans/crBanditleaderwolf.nut`
  - `scripts/entity/tactical/humans/crBarbarianFootman.nut`
  - `scripts/entity/tactical/humans/crBarbarianZerker_Low.nut`
  - `scripts/entity/tactical/humans/crBarbblacksmith.nut`
  - `scripts/entity/tactical/humans/crFootman_guest.nut`
  - `scripts/entity/tactical/humans/crHashshashin.nut`
  - `scripts/entity/tactical/humans/crHashshashin_High.nut`
  - `scripts/entity/tactical/humans/crHedgeKnight.nut`
  - `scripts/entity/tactical/humans/crHonoraryknight.nut`
  - `scripts/entity/tactical/humans/crKnight.nut`
  - `scripts/entity/tactical/humans/crKnight_guest.nut`
  - `scripts/entity/tactical/humans/crKnightcommander.nut`
  - `scripts/entity/tactical/humans/crMercenary.nut`
  - `scripts/entity/tactical/humans/crNomadFootman.nut`
  - `scripts/entity/tactical/humans/crOathbringer.nut`
  - `scripts/entity/tactical/humans/crPaladin_guest.nut`
  - `scripts/entity/tactical/humans/crPeasantblacksmith.nut`
  - `scripts/entity/tactical/humans/crPeasantbutcher.nut`
  - `scripts/entity/tactical/humans/crPeasantgravedigger.nut`
  - `scripts/entity/tactical/humans/crPeasantherbalist.nut`
  - `scripts/entity/tactical/humans/crSellsword.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran.nut`
  - `scripts/entity/tactical/humans/crSquire.nut`
  - `scripts/entity/tactical/humans/crSquireFencer.nut`
  - `scripts/entity/tactical/humans/crSquireLow.nut`
  - `scripts/entity/tactical/humans/crSquire_guest.nut`
  - `scripts/entity/tactical/humans/crSquire_normal.nut`
  - `scripts/entity/tactical/necro_zombie_dog.nut`
  - `scripts/entity/tactical/undead_player.nut`
  - `scripts/items/misc/necro_zombie_potion.nut`
  - `scripts/items/weapons/dryad/dryad_bow.nut`
  - `scripts/scenarios/world/lone_wolf_easy_scenario.nut`
  - `scripts/scenarios/world/necro_lorekeeper_scenario.nut`
  - `scripts/scenarios/world/sellswords_scenario.nut`
  - `scripts/skills/backgrounds/crsellsword_background.nut`
  - `scripts/skills/backgrounds/necro_embalmbed_slave.nut`
  - `scripts/skills/backgrounds/necro_embalmbed_soldier.nut`
  - `scripts/skills/effects/dryad_guardian_effect.nut`
  - `scripts/skills/effects/mod_ghost_possessed_effect.nut`
  - `scripts/skills/perks/perk_mummy_cursed_body.nut`

- Removed the perk trees and perks that Legends no longer has from the SSU backgrounds
  - `scripts/skills/backgrounds/crsellsword_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_donkey_background.nut`
  - `scripts/skills/backgrounds/necro_*.nut`
  - `scripts/skills/backgrounds/ssu_dryad_*.nut`

- Athlete only adds Furinkazan to the perk tree now. Removed the hooked functions that Legends no longer calls. Replaced the perks and skills that were removed from Legends
  - `mod_sellswords/hooks/skills/perks/perk_legend_athlete.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_muscularity.nut`
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`
  - `mod_sellswords/hooks/items/weapons/greenskins/legend_skullsmasher.nut`
  - `scripts/items/weapons/crranged_flail.nut`
  - `scripts/items/misc/anatomist/demon_alp_sequence_item.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_monk.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_berserker.nut`
  - `scripts/entity/tactical/humans/crPeasantminstrel.nut`
  - `scripts/entity/tactical/humans/crPeasantbutcher.nut`

- These functions exist in Legends now, so they are wrapped instead of added
  - `mod_sellswords/hooks/entity/tactical/humans/noble_greatsword.nut`
  - `mod_sellswords/hooks/skills/actives/throw_dirt_skill.nut`
  - `mod_sellswords/hooks/skills/effects/stunned_effect.nut`

- Fixed icon paths that pointed at images which no longer exist
  - `scripts/skills/perks/perk_crbeforethestorm.nut`
  - `scripts/skills/perks/perk_crirresistibleimpulse.nut`
  - `scripts/skills/perks/perk_crretrofithooks.nut`
  - `scripts/skills/perks/perk_crAudaciouscharge.nut`
  - `scripts/skills/perks/perk_crRavager.nut`
  - `scripts/skills/effects/player_levitate.nut`
  - `mod_sellswords/hooks/skills/actives/legend_demon_hound_bite_skill.nut`
  - `mod_sellswords/hooks/skills/effects/bleeding_effect.nut`
  - `mod_sellswords/hooks/skills/racial/legend_mummy_racial.nut`

- Renamed everything SSU owns to ssu_*, the old cr, chiru, tu, mod and pinyin names are gone. Covers script files and their class names, skill, item and event IDs, perks, entity types, spawn troops and parties, outfit IDs, config files and icons. Dryad content is ssu_dryad_* and Lorekeeper content is ssu_necro_*
  - `scripts/ai/tactical/agents/barbarian_zerker_agent.nut -> .../scripts/ai/tactical/agents/ssu_barbarian_zerker_agent.nut`
  - `scripts/ai/tactical/agents/crSlaveowner_agent.nut -> .../scripts/ai/tactical/agents/ssu_slaveowner_agent.nut`
  - `scripts/ai/tactical/agents/cr_goblin_rider_agent.nut -> .../scripts/ai/tactical/agents/ssu_goblin_rider_agent.nut`
  - `scripts/ai/tactical/agents/dryad_shaman_agent.nut -> .../scripts/ai/tactical/agents/ssu_dryad_shaman_agent.nut`
  - `scripts/ai/tactical/agents/ghost_fragment_agent.nut -> .../scripts/ai/tactical/agents/ssu_necro_ghost_fragment_agent.nut`
  - `scripts/ai/tactical/agents/ghost_praetorian_boss_agent.nut -> .../scripts/ai/tactical/agents/ssu_necro_ghost_praetorian_boss_agent.nut`
  - `scripts/ai/tactical/behaviors/ai_dryad_buff.nut -> .../scripts/ai/tactical/behaviors/ssu_dryad_ai_buff.nut`
  - `scripts/ai/tactical/behaviors/ai_dryad_summon.nut -> .../scripts/ai/tactical/behaviors/ssu_dryad_ai_summon.nut`
  - `scripts/ai/tactical/behaviors/ai_ghost_passive_teleport.nut -> .../scripts/ai/tactical/behaviors/ssu_necro_ai_ghost_passive_teleport.nut`
  - `scripts/ai/tactical/behaviors/ai_ghost_possess.nut -> .../scripts/ai/tactical/behaviors/ssu_necro_ai_ghost_possess.nut`
  - `scripts/ai/tactical/behaviors/ai_ghost_teleport.nut -> .../scripts/ai/tactical/behaviors/ssu_necro_ai_ghost_teleport.nut`
  - `scripts/ai/tactical/behaviors/ai_gruesome_feast_sequence.nut -> .../scripts/ai/tactical/behaviors/ssu_ai_gruesome_feast_sequence.nut`
  - `scripts/ai/tactical/behaviors/ai_spawn_ghost_fragment.nut -> .../scripts/ai/tactical/behaviors/ssu_necro_ai_spawn_ghost_fragment.nut`
  - `scripts/ai/tactical/behaviors/mod_ai_flying_skulls_player.nut -> .../scripts/ai/tactical/behaviors/ssu_necro_ai_flying_skulls_player.nut`
  - `scripts/contracts/contracts/destroy_rebellions_contract.nut -> .../scripts/contracts/contracts/ssu_destroy_rebellions_contract.nut`
  - `scripts/contracts/contracts/explore_treasures_contract.nut -> .../scripts/contracts/contracts/ssu_explore_treasures_contract.nut`
  - `scripts/contracts/contracts/purge_infection_contract.nut -> .../scripts/contracts/contracts/ssu_purge_infection_contract.nut`
  - `scripts/crafting/blueprints/banquet_blueprint.nut -> .../scripts/crafting/blueprints/ssu_banquet_blueprint.nut`
  - `scripts/crafting/blueprints/cr_acid_flask_02_blueprint.nut -> .../scripts/crafting/blueprints/ssu_acid_flask_02_blueprint.nut`
  - `scripts/crafting/blueprints/cr_horn_tabard_blueprint.nut -> .../scripts/crafting/blueprints/ssu_horn_tabard_blueprint.nut`
  - `scripts/crafting/blueprints/cr_lindwurm_helmet_layered_blueprint.nut -> .../scripts/crafting/blueprints/ssu_lindwurm_helmet_layered_blueprint.nut`
  - `scripts/crafting/blueprints/gain_ap_potion_blueprint.nut -> .../scripts/crafting/blueprints/ssu_gain_ap_potion_blueprint.nut`
  - `scripts/crafting/blueprints/hyena_helmet_layered_blueprint.nut -> .../scripts/crafting/blueprints/ssu_hyena_helmet_layered_blueprint.nut`
  - `scripts/crafting/blueprints/necro_dog_body_blueprint.nut -> .../scripts/crafting/blueprints/ssu_necro_dog_body_blueprint.nut`
  - `scripts/crafting/blueprints/necro_dog_body_blueprint2.nut -> .../scripts/crafting/blueprints/ssu_necro_dog_body_blueprint2.nut`
  - `scripts/crafting/blueprints/necro_human_body_blueprint.nut -> .../scripts/crafting/blueprints/ssu_necro_human_body_blueprint.nut`
  - `scripts/crafting/blueprints/necro_human_bones_blueprint.nut -> .../scripts/crafting/blueprints/ssu_necro_human_bones_blueprint.nut`
  - `scripts/crafting/blueprints/necro_skeleton_potion_blueprint.nut -> .../scripts/crafting/blueprints/ssu_necro_skeleton_potion_blueprint.nut`
  - `scripts/crafting/blueprints/necro_zombie_potion_blueprint.nut -> .../scripts/crafting/blueprints/ssu_necro_zombie_potion_blueprint.nut`
  - `scripts/crafting/blueprints/salad_blueprint.nut -> .../scripts/crafting/blueprints/ssu_salad_blueprint.nut`
  - `scripts/encounters/events/cr_anatomist_recruit_encounter.nut -> .../scripts/encounters/events/ssu_anatomist_recruit_encounter.nut`
  - `scripts/entity/tactical/boss_undead_player.nut -> .../scripts/entity/tactical/ssu_necro_boss_undead_player.nut`
  - `scripts/entity/tactical/enemies/crConqueror.nut -> .../scripts/entity/tactical/enemies/ssu_conqueror.nut`
  - `scripts/entity/tactical/enemies/crDeathknight.nut -> .../scripts/entity/tactical/enemies/ssu_deathknight.nut`
  - `scripts/entity/tactical/enemies/crFallenbetrayer.nut -> .../scripts/entity/tactical/enemies/ssu_fallenbetrayer.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider00.nut -> .../scripts/entity/tactical/enemies/ssu_goblin_rider00.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider01.nut -> .../scripts/entity/tactical/enemies/ssu_goblin_rider01.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider02.nut -> .../scripts/entity/tactical/enemies/ssu_goblin_rider02.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider03.nut -> .../scripts/entity/tactical/enemies/ssu_goblin_rider03.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider04.nut -> .../scripts/entity/tactical/enemies/ssu_goblin_rider04.nut`
  - `scripts/entity/tactical/enemies/crGoblinwarrior.nut -> .../scripts/entity/tactical/enemies/ssu_goblinwarrior.nut`
  - `scripts/entity/tactical/enemies/crNecromancer.nut -> .../scripts/entity/tactical/enemies/ssu_necromancer.nut`
  - `scripts/entity/tactical/enemies/crOrcGrunt.nut -> .../scripts/entity/tactical/enemies/ssu_orc_grunt.nut`
  - `scripts/entity/tactical/enemies/crOrcPackleader.nut -> .../scripts/entity/tactical/enemies/ssu_orc_packleader.nut`
  - `scripts/entity/tactical/enemies/crOrcPillager.nut -> .../scripts/entity/tactical/enemies/ssu_orc_pillager.nut`
  - `scripts/entity/tactical/enemies/crOrcVanguard.nut -> .../scripts/entity/tactical/enemies/ssu_orc_vanguard.nut`
  - `scripts/entity/tactical/enemies/crOrcWarlock.nut -> .../scripts/entity/tactical/enemies/ssu_orc_warlock.nut`
  - `scripts/entity/tactical/enemies/crSkeleton.nut -> .../scripts/entity/tactical/enemies/ssu_skeleton.nut`
  - `scripts/entity/tactical/enemies/crSkeleton_pol.nut -> .../scripts/entity/tactical/enemies/ssu_skeleton_pol.nut`
  - `scripts/entity/tactical/enemies/crZombieArbalester.nut -> .../scripts/entity/tactical/enemies/ssu_zombie_arbalester.nut`
  - `scripts/entity/tactical/enemies/crZombieBillman.nut -> .../scripts/entity/tactical/enemies/ssu_zombie_billman.nut`
  - `scripts/entity/tactical/enemies/crZombieFootman.nut -> .../scripts/entity/tactical/enemies/ssu_zombie_footman.nut`
  - `scripts/entity/tactical/enemies/crZombieZweihander.nut -> .../scripts/entity/tactical/enemies/ssu_zombie_zweihander.nut`
  - `scripts/entity/tactical/enemies/crZombieswordmaster.nut -> .../scripts/entity/tactical/enemies/ssu_zombieswordmaster.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_archer.nut -> .../scripts/entity/tactical/enemies/ssu_dryad_enemy_archer.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_boss.nut -> .../scripts/entity/tactical/enemies/ssu_dryad_enemy_boss.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_grunt.nut -> .../scripts/entity/tactical/enemies/ssu_dryad_enemy_grunt.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_shaman.nut -> .../scripts/entity/tactical/enemies/ssu_dryad_enemy_shaman.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_tamer.nut -> .../scripts/entity/tactical/enemies/ssu_dryad_enemy_tamer.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_warrior.nut -> .../scripts/entity/tactical/enemies/ssu_dryad_enemy_warrior.nut`
  - `scripts/entity/tactical/enemies/dryad_lindy.nut -> .../scripts/entity/tactical/enemies/ssu_dryad_lindy.nut`
  - `scripts/entity/tactical/enemies/dryad_lindy_tail.nut -> .../scripts/entity/tactical/enemies/ssu_dryad_lindy_tail.nut`
  - `scripts/entity/tactical/enemies/dryad_snake.nut -> .../scripts/entity/tactical/enemies/ssu_dryad_snake.nut`
  - `scripts/entity/tactical/enemies/dryad_unhold.nut -> .../scripts/entity/tactical/enemies/ssu_dryad_unhold.nut`
  - `scripts/entity/tactical/enemies/dryad_wolf.nut -> .../scripts/entity/tactical/enemies/ssu_dryad_wolf.nut`
  - `scripts/entity/tactical/enemies/ghost_praetorian_boss.nut -> .../scripts/entity/tactical/enemies/ssu_necro_ghost_praetorian_boss.nut`
  - `scripts/entity/tactical/enemies/ghost_praetorian_boss_fragment.nut -> .../scripts/entity/tactical/enemies/ssu_necro_ghost_praetorian_boss_fragment.nut`
  - `scripts/entity/tactical/ghost_player.nut -> .../scripts/entity/tactical/ssu_necro_ghost_player.nut`
  - `scripts/entity/tactical/humans/Solemner.nut -> .../scripts/entity/tactical/humans/ssu_solemner.nut`
  - `scripts/entity/tactical/humans/crAbjectfighter.nut -> .../scripts/entity/tactical/humans/ssu_abjectfighter.nut`
  - `scripts/entity/tactical/humans/crAbjectgladiator.nut -> .../scripts/entity/tactical/humans/ssu_abjectgladiator.nut`
  - `scripts/entity/tactical/humans/crAbjectgladiator02.nut -> .../scripts/entity/tactical/humans/ssu_abjectgladiator02.nut`
  - `scripts/entity/tactical/humans/crArbalester_guest.nut -> .../scripts/entity/tactical/humans/ssu_arbalester_guest.nut`
  - `scripts/entity/tactical/humans/crBanditArbalester.nut -> .../scripts/entity/tactical/humans/ssu_bandit_arbalester.nut`
  - `scripts/entity/tactical/humans/crBanditBillman.nut -> .../scripts/entity/tactical/humans/ssu_bandit_billman.nut`
  - `scripts/entity/tactical/humans/crBanditFootman.nut -> .../scripts/entity/tactical/humans/ssu_bandit_footman.nut`
  - `scripts/entity/tactical/humans/crBanditSergeant.nut -> .../scripts/entity/tactical/humans/ssu_bandit_sergeant.nut`
  - `scripts/entity/tactical/humans/crBanditZweihander.nut -> .../scripts/entity/tactical/humans/ssu_bandit_zweihander.nut`
  - `scripts/entity/tactical/humans/crBanditleaderwolf.nut -> .../scripts/entity/tactical/humans/ssu_banditleaderwolf.nut`
  - `scripts/entity/tactical/humans/crBarbarianArbalester.nut -> .../scripts/entity/tactical/humans/ssu_barbarian_arbalester.nut`
  - `scripts/entity/tactical/humans/crBarbarianBillman.nut -> .../scripts/entity/tactical/humans/ssu_barbarian_billman.nut`
  - `scripts/entity/tactical/humans/crBarbarianChampionhigh.nut -> .../scripts/entity/tactical/humans/ssu_barbarian_championhigh.nut`
  - `scripts/entity/tactical/humans/crBarbarianFootman.nut -> .../scripts/entity/tactical/humans/ssu_barbarian_footman.nut`
  - `scripts/entity/tactical/humans/crBarbarianKing.nut -> .../scripts/entity/tactical/humans/ssu_barbarian_king.nut`
  - `scripts/entity/tactical/humans/crBarbarianSergeant.nut -> .../scripts/entity/tactical/humans/ssu_barbarian_sergeant.nut`
  - `scripts/entity/tactical/humans/crBarbarianZerker_High.nut -> .../scripts/entity/tactical/humans/ssu_barbarian_zerker_high.nut`
  - `scripts/entity/tactical/humans/crBarbarianZerker_Low.nut -> .../scripts/entity/tactical/humans/ssu_barbarian_zerker_low.nut`
  - `scripts/entity/tactical/humans/crBarbarianZweihander.nut -> .../scripts/entity/tactical/humans/ssu_barbarian_zweihander.nut`
  - `scripts/entity/tactical/humans/crBarbblacksmith.nut -> .../scripts/entity/tactical/humans/ssu_barbblacksmith.nut`
  - `scripts/entity/tactical/humans/crBarbhunter.nut -> .../scripts/entity/tactical/humans/ssu_barbhunter.nut`
  - `scripts/entity/tactical/humans/crBaron.nut -> .../scripts/entity/tactical/humans/ssu_baron.nut`
  - `scripts/entity/tactical/humans/crBaron02.nut -> .../scripts/entity/tactical/humans/ssu_baron02.nut`
  - `scripts/entity/tactical/humans/crBillman_guest.nut -> .../scripts/entity/tactical/humans/ssu_billman_guest.nut`
  - `scripts/entity/tactical/humans/crConscript.nut -> .../scripts/entity/tactical/humans/ssu_conscript.nut`
  - `scripts/entity/tactical/humans/crDesperado.nut -> .../scripts/entity/tactical/humans/ssu_desperado.nut`
  - `scripts/entity/tactical/humans/crDesperado_High.nut -> .../scripts/entity/tactical/humans/ssu_desperado_high.nut`
  - `scripts/entity/tactical/humans/crDesperado_Low.nut -> .../scripts/entity/tactical/humans/ssu_desperado_low.nut`
  - `scripts/entity/tactical/humans/crDesperado_Weak.nut -> .../scripts/entity/tactical/humans/ssu_desperado_weak.nut`
  - `scripts/entity/tactical/humans/crFootman_guest.nut -> .../scripts/entity/tactical/humans/ssu_footman_guest.nut`
  - `scripts/entity/tactical/humans/crGuardsman.nut -> .../scripts/entity/tactical/humans/ssu_guardsman.nut`
  - `scripts/entity/tactical/humans/crGuardsman_pol.nut -> .../scripts/entity/tactical/humans/ssu_guardsman_pol.nut`
  - `scripts/entity/tactical/humans/crHashshashin.nut -> .../scripts/entity/tactical/humans/ssu_hashshashin.nut`
  - `scripts/entity/tactical/humans/crHashshashin_High.nut -> .../scripts/entity/tactical/humans/ssu_hashshashin_high.nut`
  - `scripts/entity/tactical/humans/crHashshashin_Low.nut -> .../scripts/entity/tactical/humans/ssu_hashshashin_low.nut`
  - `scripts/entity/tactical/humans/crHedgeKnight.nut -> .../scripts/entity/tactical/humans/ssu_hedge_knight.nut`
  - `scripts/entity/tactical/humans/crHonoraryknight.nut -> .../scripts/entity/tactical/humans/ssu_honoraryknight.nut`
  - `scripts/entity/tactical/humans/crImmortal.nut -> .../scripts/entity/tactical/humans/ssu_immortal.nut`
  - `scripts/entity/tactical/humans/crInfantry.nut -> .../scripts/entity/tactical/humans/ssu_infantry.nut`
  - `scripts/entity/tactical/humans/crKnight.nut -> .../scripts/entity/tactical/humans/ssu_knight.nut`
  - `scripts/entity/tactical/humans/crKnight_guest.nut -> .../scripts/entity/tactical/humans/ssu_knight_guest.nut`
  - `scripts/entity/tactical/humans/crKnightcommander.nut -> .../scripts/entity/tactical/humans/ssu_knightcommander.nut`
  - `scripts/entity/tactical/humans/crLindwurm_slayer.nut -> .../scripts/entity/tactical/humans/ssu_lindwurm_slayer.nut`
  - `scripts/entity/tactical/humans/crManhunter.nut -> .../scripts/entity/tactical/humans/ssu_manhunter.nut`
  - `scripts/entity/tactical/humans/crMercenary.nut -> .../scripts/entity/tactical/humans/ssu_mercenary.nut`
  - `scripts/entity/tactical/humans/crNomadArbalester.nut -> .../scripts/entity/tactical/humans/ssu_nomad_arbalester.nut`
  - `scripts/entity/tactical/humans/crNomadBillman.nut -> .../scripts/entity/tactical/humans/ssu_nomad_billman.nut`
  - `scripts/entity/tactical/humans/crNomadFootman.nut -> .../scripts/entity/tactical/humans/ssu_nomad_footman.nut`
  - `scripts/entity/tactical/humans/crNomadScavenger.nut -> .../scripts/entity/tactical/humans/ssu_nomad_scavenger.nut`
  - `scripts/entity/tactical/humans/crNomadSergeant.nut -> .../scripts/entity/tactical/humans/ssu_nomad_sergeant.nut`
  - `scripts/entity/tactical/humans/crNomadZweihander.nut -> .../scripts/entity/tactical/humans/ssu_nomad_zweihander.nut`
  - `scripts/entity/tactical/humans/crOathbringer.nut -> .../scripts/entity/tactical/humans/ssu_oathbringer.nut`
  - `scripts/entity/tactical/humans/crOutlander.nut -> .../scripts/entity/tactical/humans/ssu_outlander.nut`
  - `scripts/entity/tactical/humans/crPaladin_guest.nut -> .../scripts/entity/tactical/humans/ssu_paladin_guest.nut`
  - `scripts/entity/tactical/humans/crPeasantblacksmith.nut -> .../scripts/entity/tactical/humans/ssu_peasantblacksmith.nut`
  - `scripts/entity/tactical/humans/crPeasantbutcher.nut -> .../scripts/entity/tactical/humans/ssu_peasantbutcher.nut`
  - `scripts/entity/tactical/humans/crPeasantgravedigger.nut -> .../scripts/entity/tactical/humans/ssu_peasantgravedigger.nut`
  - `scripts/entity/tactical/humans/crPeasantherbalist.nut -> .../scripts/entity/tactical/humans/ssu_peasantherbalist.nut`
  - `scripts/entity/tactical/humans/crPeasantjuggler.nut -> .../scripts/entity/tactical/humans/ssu_peasantjuggler.nut`
  - `scripts/entity/tactical/humans/crPeasantkiller.nut -> .../scripts/entity/tactical/humans/ssu_peasantkiller.nut`
  - `scripts/entity/tactical/humans/crPeasantminstrel.nut -> .../scripts/entity/tactical/humans/ssu_peasantminstrel.nut`
  - `scripts/entity/tactical/humans/crRetiredsoldier.nut -> .../scripts/entity/tactical/humans/ssu_retiredsoldier.nut`
  - `scripts/entity/tactical/humans/crRetiredsoldierpol.nut -> .../scripts/entity/tactical/humans/ssu_retiredsoldierpol.nut`
  - `scripts/entity/tactical/humans/crSellsword.nut -> .../scripts/entity/tactical/humans/ssu_sellsword.nut`
  - `scripts/entity/tactical/humans/crSellsword_Banner.nut -> .../scripts/entity/tactical/humans/ssu_sellsword_banner.nut`
  - `scripts/entity/tactical/humans/crSellsword_Elite.nut -> .../scripts/entity/tactical/humans/ssu_sellsword_elite.nut`
  - `scripts/entity/tactical/humans/crSellsword_Lieutenant.nut -> .../scripts/entity/tactical/humans/ssu_sellsword_lieutenant.nut`
  - `scripts/entity/tactical/humans/crSellsword_Polearm.nut -> .../scripts/entity/tactical/humans/ssu_sellsword_polearm.nut`
  - `scripts/entity/tactical/humans/crSellsword_Ranger.nut -> .../scripts/entity/tactical/humans/ssu_sellsword_ranger.nut`
  - `scripts/entity/tactical/humans/crSellsword_Sergeant.nut -> .../scripts/entity/tactical/humans/ssu_sellsword_sergeant.nut`
  - `scripts/entity/tactical/humans/crSellsword_Tank.nut -> .../scripts/entity/tactical/humans/ssu_sellsword_tank.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran.nut -> .../scripts/entity/tactical/humans/ssu_sellswordveteran.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Polearm.nut -> .../scripts/entity/tactical/humans/ssu_sellswordveteran_polearm.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Ranger.nut -> .../scripts/entity/tactical/humans/ssu_sellswordveteran_ranger.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Tank.nut -> .../scripts/entity/tactical/humans/ssu_sellswordveteran_tank.nut`
  - `scripts/entity/tactical/humans/crSergeant_guest.nut -> .../scripts/entity/tactical/humans/ssu_sergeant_guest.nut`
  - `scripts/entity/tactical/humans/crSlaveowner.nut -> .../scripts/entity/tactical/humans/ssu_slaveowner.nut`
  - `scripts/entity/tactical/humans/crSlayer.nut -> .../scripts/entity/tactical/humans/ssu_slayer.nut`
  - `scripts/entity/tactical/humans/crSquire.nut -> .../scripts/entity/tactical/humans/ssu_squire.nut`
  - `scripts/entity/tactical/humans/crSquireFencer.nut -> .../scripts/entity/tactical/humans/ssu_squire_fencer.nut`
  - `scripts/entity/tactical/humans/crSquireLow.nut -> .../scripts/entity/tactical/humans/ssu_squire_low.nut`
  - `scripts/entity/tactical/humans/crSquire_guest.nut -> .../scripts/entity/tactical/humans/ssu_squire_guest.nut`
  - `scripts/entity/tactical/humans/crSquire_normal.nut -> .../scripts/entity/tactical/humans/ssu_squire_normal.nut`
  - `scripts/entity/tactical/humans/crStandardBearer_guest.nut -> .../scripts/entity/tactical/humans/ssu_standard_bearer_guest.nut`
  - `scripts/entity/tactical/humans/crWarden.nut -> .../scripts/entity/tactical/humans/ssu_warden.nut`
  - `scripts/entity/tactical/humans/crZweihander_guest.nut -> .../scripts/entity/tactical/humans/ssu_zweihander_guest.nut`
  - `scripts/entity/tactical/necro_zombie_dog.nut -> .../scripts/entity/tactical/ssu_necro_zombie_dog.nut`
  - `scripts/entity/tactical/undead_player.nut -> .../scripts/entity/tactical/ssu_necro_undead_player.nut`
  - `scripts/entity/world/locations/crbandit_camp_location.nut -> .../scripts/entity/world/locations/ssu_bandit_camp_location.nut`
  - `scripts/entity/world/locations/crbandit_ruins_location.nut -> .../scripts/entity/world/locations/ssu_bandit_ruins_location.nut`
  - `scripts/entity/world/locations/crorc_fortress_location.nut -> .../scripts/entity/world/locations/ssu_orc_fortress_location.nut`
  - `scripts/entity/world/locations/crss_camp_location.nut -> .../scripts/entity/world/locations/ssu_ss_camp_location.nut`
  - `scripts/entity/world/locations/dryad_tree_location.nut -> .../scripts/entity/world/locations/ssu_dryad_tree_location.nut`
  - `scripts/entity/world/locations/kriegsgeist_location.nut -> .../scripts/entity/world/locations/ssu_necro_kriegsgeist_location.nut`
  - `scripts/events/events/cr_companion_event.nut -> .../scripts/events/events/ssu_companion_event.nut`
  - `scripts/events/events/cr_swordsambiton_event_1.nut -> .../scripts/events/events/ssu_swordsambiton_event_1.nut`
  - `scripts/events/events/cr_swordsambiton_event_2.nut -> .../scripts/events/events/ssu_swordsambiton_event_2.nut`
  - `scripts/events/events/cr_swordsambiton_event_3.nut -> .../scripts/events/events/ssu_swordsambiton_event_3.nut`
  - `scripts/events/events/cr_swordsambiton_event_4.nut -> .../scripts/events/events/ssu_swordsambiton_event_4.nut`
  - `scripts/events/events/cr_swordsambiton_event_5.nut -> .../scripts/events/events/ssu_swordsambiton_event_5.nut`
  - `scripts/events/events/cr_swordsambiton_event_6.nut -> .../scripts/events/events/ssu_swordsambiton_event_6.nut`
  - `scripts/events/events/cr_swordsambiton_event_7.nut -> .../scripts/events/events/ssu_swordsambiton_event_7.nut`
  - `scripts/events/events/cr_volunteer_event.nut -> .../scripts/events/events/ssu_volunteer_event.nut`
  - `scripts/events/events/crorc_fortress_destroyed_event.nut -> .../scripts/events/events/ssu_orc_fortress_destroyed_event.nut`
  - `scripts/events/events/dlc6/location/sunken_library_necro_event.nut -> .../scripts/events/events/dlc6/location/ssu_necro_sunken_library_event.nut`
  - `scripts/events/events/dryad_tree_enter_event.nut -> .../scripts/events/events/ssu_dryad_tree_enter_event.nut`
  - `scripts/events/events/kriegsgeist_castle_enter_event.nut -> .../scripts/events/events/ssu_necro_kriegsgeist_castle_enter_event.nut`
  - `scripts/events/events/necro_lorekeeper_intro_event.nut -> .../scripts/events/events/ssu_necro_lorekeeper_intro_event.nut`
  - `scripts/events/events/necro_recruit_undead_event.nut -> .../scripts/events/events/ssu_necro_recruit_undead_event.nut`
  - `scripts/events/events/sellswords_intro_event.nut -> .../scripts/events/events/ssu_sellswords_intro_event.nut`
  - `scripts/events/events/special/crcheck_difficulty_event.nut -> .../scripts/events/events/special/ssu_check_difficulty_event.nut`
  - `scripts/factions/contracts/destroy_rebellions_action.nut -> .../scripts/factions/contracts/ssu_destroy_rebellions_action.nut`
  - `scripts/factions/contracts/explore_treasures_action.nut -> .../scripts/factions/contracts/ssu_explore_treasures_action.nut`
  - `scripts/factions/contracts/purge_infection_action.nut -> .../scripts/factions/contracts/ssu_purge_infection_action.nut`
  - `scripts/items/accessory/militia_armband_item.nut -> .../scripts/items/accessory/ssu_militia_armband_item.nut`
  - `scripts/items/ammo/forest_heart_ammo.nut -> .../scripts/items/ammo/ssu_dryad_forest_heart_ammo.nut`
  - `scripts/items/ammo/quiver_of_bleeding_arrows.nut -> .../scripts/items/ammo/ssu_quiver_of_bleeding_arrows.nut`
  - `scripts/items/ammo/quiver_of_bleeding_bolts.nut -> .../scripts/items/ammo/ssu_quiver_of_bleeding_bolts.nut`
  - `scripts/items/ammo/quiver_of_fire_arrows.nut -> .../scripts/items/ammo/ssu_quiver_of_fire_arrows.nut`
  - `scripts/items/ammo/quiver_of_fire_bolts.nut -> .../scripts/items/ammo/ssu_quiver_of_fire_bolts.nut`
  - `scripts/items/ammo/quiver_of_freezing_arrows.nut -> .../scripts/items/ammo/ssu_quiver_of_freezing_arrows.nut`
  - `scripts/items/ammo/quiver_of_freezing_bolts.nut -> .../scripts/items/ammo/ssu_quiver_of_freezing_bolts.nut`
  - `scripts/items/ammo/quiver_of_phantom_arrows.nut -> .../scripts/items/ammo/ssu_quiver_of_phantom_arrows.nut`
  - `scripts/items/ammo/quiver_of_phantom_bolts.nut -> .../scripts/items/ammo/ssu_quiver_of_phantom_bolts.nut`
  - `scripts/items/ammo/quiver_of_poisoned_arrows.nut -> .../scripts/items/ammo/ssu_quiver_of_poisoned_arrows.nut`
  - `scripts/items/ammo/quiver_of_poisoned_bolts.nut -> .../scripts/items/ammo/ssu_quiver_of_poisoned_bolts.nut`
  - `scripts/items/armor/greenskins/cr_orc_berserker_light_armor.nut -> .../scripts/items/armor/greenskins/ssu_orc_berserker_light_armor.nut`
  - `scripts/items/armor/greenskins/cr_orc_berserker_medium_armor.nut -> .../scripts/items/armor/greenskins/ssu_orc_berserker_medium_armor.nut`
  - `scripts/items/armor/greenskins/cr_orc_grunt_heavy_armor.nut -> .../scripts/items/armor/greenskins/ssu_orc_grunt_heavy_armor.nut`
  - `scripts/items/armor/greenskins/cr_orc_grunt_light_armor.nut -> .../scripts/items/armor/greenskins/ssu_orc_grunt_light_armor.nut`
  - `scripts/items/armor/greenskins/cr_orc_grunt_medium_armor.nut -> .../scripts/items/armor/greenskins/ssu_orc_grunt_medium_armor.nut`
  - `scripts/items/armor/greenskins/cr_orc_packleader_heavy_armor.nut -> .../scripts/items/armor/greenskins/ssu_orc_packleader_heavy_armor.nut`
  - `scripts/items/armor/greenskins/cr_orc_packleader_light_armor.nut -> .../scripts/items/armor/greenskins/ssu_orc_packleader_light_armor.nut`
  - `scripts/items/armor/greenskins/cr_orc_packleader_medium_armor.nut -> .../scripts/items/armor/greenskins/ssu_orc_packleader_medium_armor.nut`
  - `scripts/items/armor/guerdan_armor.nut -> .../scripts/items/armor/ssu_guerdan_armor.nut`
  - `scripts/items/helmets/cr_helmet_orc_bear_head_helm.nut -> .../scripts/items/helmets/ssu_helmet_orc_bear_head_helm.nut`
  - `scripts/items/helmets/cr_helmet_orc_bone_helm.nut -> .../scripts/items/helmets/ssu_helmet_orc_bone_helm.nut`
  - `scripts/items/helmets/cr_helmet_orc_faceplate_helm.nut -> .../scripts/items/helmets/ssu_helmet_orc_faceplate_helm.nut`
  - `scripts/items/helmets/cr_helmet_orc_packleader_heavy_helm.nut -> .../scripts/items/helmets/ssu_helmet_orc_packleader_heavy_helm.nut`
  - `scripts/items/helmets/cr_helmet_orc_packleader_medium_helm.nut -> .../scripts/items/helmets/ssu_helmet_orc_packleader_medium_helm.nut`
  - `scripts/items/legend_armor/armor_upgrades/dryad_pauldrons_archer.nut -> .../scripts/items/legend_armor/armor_upgrades/ssu_dryad_pauldrons_archer.nut`
  - `scripts/items/legend_armor/armor_upgrades/dryad_pauldrons_grunt.nut -> .../scripts/items/legend_armor/armor_upgrades/ssu_dryad_pauldrons_grunt.nut`
  - `scripts/items/legend_armor/armor_upgrades/dryad_pauldrons_shaman.nut -> .../scripts/items/legend_armor/armor_upgrades/ssu_dryad_pauldrons_shaman.nut`
  - `scripts/items/legend_armor/armor_upgrades/dryad_pauldrons_tamer.nut -> .../scripts/items/legend_armor/armor_upgrades/ssu_dryad_pauldrons_tamer.nut`
  - `scripts/items/legend_armor/armor_upgrades/dryad_pauldrons_warrior.nut -> .../scripts/items/legend_armor/armor_upgrades/ssu_dryad_pauldrons_warrior.nut`
  - `scripts/items/legend_armor/chain/cr_armor_hauberk_sleevless_named.nut -> .../scripts/items/legend_armor/chain/ssu_armor_hauberk_sleevless_named.nut`
  - `scripts/items/legend_armor/chain/dryad_chain_archer.nut -> .../scripts/items/legend_armor/chain/ssu_dryad_chain_archer.nut`
  - `scripts/items/legend_armor/chain/dryad_chain_grunt.nut -> .../scripts/items/legend_armor/chain/ssu_dryad_chain_grunt.nut`
  - `scripts/items/legend_armor/chain/dryad_chain_shaman.nut -> .../scripts/items/legend_armor/chain/ssu_dryad_chain_shaman.nut`
  - `scripts/items/legend_armor/chain/dryad_chain_tamer.nut -> .../scripts/items/legend_armor/chain/ssu_dryad_chain_tamer.nut`
  - `scripts/items/legend_armor/chain/dryad_chain_warrior.nut -> .../scripts/items/legend_armor/chain/ssu_dryad_chain_warrior.nut`
  - `scripts/items/legend_armor/cloak/dryad_cloak_archer.nut -> .../scripts/items/legend_armor/cloak/ssu_dryad_cloak_archer.nut`
  - `scripts/items/legend_armor/cloak/dryad_cloak_grunt.nut -> .../scripts/items/legend_armor/cloak/ssu_dryad_cloak_grunt.nut`
  - `scripts/items/legend_armor/cloak/dryad_cloak_shaman.nut -> .../scripts/items/legend_armor/cloak/ssu_dryad_cloak_shaman.nut`
  - `scripts/items/legend_armor/cloak/dryad_cloak_tamer.nut -> .../scripts/items/legend_armor/cloak/ssu_dryad_cloak_tamer.nut`
  - `scripts/items/legend_armor/cloak/dryad_cloak_warrior.nut -> .../scripts/items/legend_armor/cloak/ssu_dryad_cloak_warrior.nut`
  - `scripts/items/legend_armor/cloak/necro_embalmbed_soldier_body.nut -> .../scripts/items/legend_armor/cloak/ssu_necro_embalmbed_soldier_body.nut`
  - `scripts/items/legend_armor/cloak/necro_lorekeeper_body.nut -> .../scripts/items/legend_armor/cloak/ssu_necro_lorekeeper_body.nut`
  - `scripts/items/legend_armor/cloth/dryad_cloth.nut -> .../scripts/items/legend_armor/cloth/ssu_dryad_cloth.nut`
  - `scripts/items/legend_armor/plate/cr_adorned_heavy_plate.nut -> .../scripts/items/legend_armor/plate/ssu_adorned_heavy_plate.nut`
  - `scripts/items/legend_armor/plate/cr_adorned_mail_shirt.nut -> .../scripts/items/legend_armor/plate/ssu_adorned_mail_shirt.nut`
  - `scripts/items/legend_armor/plate/cr_adorned_warriors_plate.nut -> .../scripts/items/legend_armor/plate/ssu_adorned_warriors_plate.nut`
  - `scripts/items/legend_armor/plate/cr_emperors_armor.nut -> .../scripts/items/legend_armor/plate/ssu_emperors_armor.nut`
  - `scripts/items/legend_armor/plate/cr_ijirok_armor.nut -> .../scripts/items/legend_armor/plate/ssu_ijirok_armor.nut`
  - `scripts/items/legend_armor/plate/cr_leather_lamellar_harness_heavy_rotten.nut -> .../scripts/items/legend_armor/plate/ssu_leather_lamellar_harness_heavy_rotten.nut`
  - `scripts/items/legend_armor/plate/cr_leather_lamellar_heavy_rotten.nut -> .../scripts/items/legend_armor/plate/ssu_leather_lamellar_heavy_rotten.nut`
  - `scripts/items/legend_armor/plate/cr_lindwurm_armor.nut -> .../scripts/items/legend_armor/plate/ssu_lindwurm_armor.nut`
  - `scripts/items/legend_armor/plate/cr_mountain_armor.nut -> .../scripts/items/legend_armor/plate/ssu_mountain_armor.nut`
  - `scripts/items/legend_armor/plate/cr_named_heraldic_mail.nut -> .../scripts/items/legend_armor/plate/ssu_named_heraldic_mail.nut`
  - `scripts/items/legend_armor/plate/cr_named_lindwurm_armor.nut -> .../scripts/items/legend_armor/plate/ssu_named_lindwurm_armor.nut`
  - `scripts/items/legend_armor/plate/cr_named_mountain_armor.nut -> .../scripts/items/legend_armor/plate/ssu_named_mountain_armor.nut`
  - `scripts/items/legend_armor/plate/cr_named_noble_mail_armor.nut -> .../scripts/items/legend_armor/plate/ssu_named_noble_mail_armor.nut`
  - `scripts/items/legend_armor/plate/cr_named_plated_mail_hauberk.nut -> .../scripts/items/legend_armor/plate/ssu_named_plated_mail_hauberk.nut`
  - `scripts/items/legend_armor/plate/cr_named_sellswords_armor.nut -> .../scripts/items/legend_armor/plate/ssu_named_sellswords_armor.nut`
  - `scripts/items/legend_armor/plate/cr_named_skin_armor.nut -> .../scripts/items/legend_armor/plate/ssu_named_skin_armor.nut`
  - `scripts/items/legend_armor/plate/cr_skin_armor.nut -> .../scripts/items/legend_armor/plate/ssu_skin_armor.nut`
  - `scripts/items/legend_armor/plate/dryad_plate_archer.nut -> .../scripts/items/legend_armor/plate/ssu_dryad_plate_archer.nut`
  - `scripts/items/legend_armor/plate/dryad_plate_grunt.nut -> .../scripts/items/legend_armor/plate/ssu_dryad_plate_grunt.nut`
  - `scripts/items/legend_armor/plate/dryad_plate_shaman.nut -> .../scripts/items/legend_armor/plate/ssu_dryad_plate_shaman.nut`
  - `scripts/items/legend_armor/plate/dryad_plate_tamer.nut -> .../scripts/items/legend_armor/plate/ssu_dryad_plate_tamer.nut`
  - `scripts/items/legend_armor/plate/dryad_plate_warrior.nut -> .../scripts/items/legend_armor/plate/ssu_dryad_plate_warrior.nut`
  - `scripts/items/legend_armor/tabard/cr_horn_tabard.nut -> .../scripts/items/legend_armor/tabard/ssu_horn_tabard.nut`
  - `scripts/items/legend_armor/tabard/necro_embalmbed_priest_body.nut -> .../scripts/items/legend_armor/tabard/ssu_necro_embalmbed_priest_body.nut`
  - `scripts/items/legend_helmets/helm/cr_adorned_closed_flat_top_with_mail.nut -> .../scripts/items/legend_helmets/helm/ssu_adorned_closed_flat_top_with_mail.nut`
  - `scripts/items/legend_helmets/helm/cr_adorned_full_helm.nut -> .../scripts/items/legend_helmets/helm/ssu_adorned_full_helm.nut`
  - `scripts/items/legend_helmets/helm/cr_death_knight_great_helm.nut -> .../scripts/items/legend_helmets/helm/ssu_death_knight_great_helm.nut`
  - `scripts/items/legend_helmets/helm/cr_death_knight_great_helm_02.nut -> .../scripts/items/legend_helmets/helm/ssu_death_knight_great_helm_02.nut`
  - `scripts/items/legend_helmets/helm/cr_emperors_countenance.nut -> .../scripts/items/legend_helmets/helm/ssu_emperors_countenance.nut`
  - `scripts/items/legend_helmets/helm/cr_helmet_orc_bear_head_helm.nut -> .../scripts/items/legend_helmets/helm/ssu_helmet_orc_bear_head_helm.nut`
  - `scripts/items/legend_helmets/helm/cr_helmet_orc_bone_helm.nut -> .../scripts/items/legend_helmets/helm/ssu_helmet_orc_bone_helm.nut`
  - `scripts/items/legend_helmets/helm/cr_helmet_orc_faceplate_helm.nut -> .../scripts/items/legend_helmets/helm/ssu_helmet_orc_faceplate_helm.nut`
  - `scripts/items/legend_helmets/helm/cr_helmet_orc_packleader_heavy_helm.nut -> .../scripts/items/legend_helmets/helm/ssu_helmet_orc_packleader_heavy_helm.nut`
  - `scripts/items/legend_helmets/helm/cr_helmet_orc_packleader_medium_helm.nut -> .../scripts/items/legend_helmets/helm/ssu_helmet_orc_packleader_medium_helm.nut`
  - `scripts/items/legend_helmets/helm/cr_ijirok_helmet.nut -> .../scripts/items/legend_helmets/helm/ssu_ijirok_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_knightly_fullhelm.nut -> .../scripts/items/legend_helmets/helm/ssu_knightly_fullhelm.nut`
  - `scripts/items/legend_helmets/helm/cr_lindwurm_helmet.nut -> .../scripts/items/legend_helmets/helm/ssu_lindwurm_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_mountain_helmet.nut -> .../scripts/items/legend_helmets/helm/ssu_mountain_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_named_conic_helmet.nut -> .../scripts/items/legend_helmets/helm/ssu_named_conic_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_named_lindwurm_helmet.nut -> .../scripts/items/legend_helmets/helm/ssu_named_lindwurm_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_named_mountain_helmet.nut -> .../scripts/items/legend_helmets/helm/ssu_named_mountain_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_named_nordic_helmet.nut -> .../scripts/items/legend_helmets/helm/ssu_named_nordic_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_named_red_and_gold_band_helmet.nut -> .../scripts/items/legend_helmets/helm/ssu_named_red_and_gold_band_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_named_steppe_helmet_with_mail.nut -> .../scripts/items/legend_helmets/helm/ssu_named_steppe_helmet_with_mail.nut`
  - `scripts/items/legend_helmets/helm/dryad_helm_archer.nut -> .../scripts/items/legend_helmets/helm/ssu_dryad_helm_archer.nut`
  - `scripts/items/legend_helmets/helm/dryad_helm_shaman.nut -> .../scripts/items/legend_helmets/helm/ssu_dryad_helm_shaman.nut`
  - `scripts/items/legend_helmets/helm/dryad_helm_tamer.nut -> .../scripts/items/legend_helmets/helm/ssu_dryad_helm_tamer.nut`
  - `scripts/items/legend_helmets/helm/dryad_helm_warrior.nut -> .../scripts/items/legend_helmets/helm/ssu_dryad_helm_warrior.nut`
  - `scripts/items/legend_helmets/helmets/crfemaleknight_helmet.nut -> .../scripts/items/legend_helmets/helmets/ssu_femaleknight_helmet.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_enclave_armet.nut -> .../scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_enclave_armet.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_enclave_great_bascinet.nut -> .../scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_enclave_great_bascinet.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_enclave_great_helm.nut -> .../scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_enclave_great_helm.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_enclave_great_helm_late.nut -> .../scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_enclave_great_helm_late.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_enclave_venitian_bascinet.nut -> .../scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_enclave_venitian_bascinet.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_frogmouth_faceplate.nut -> .../scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_frogmouth_faceplate.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_great_helm_armet.nut -> .../scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_armet.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_great_helm_armet_heavy.nut -> .../scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_armet_heavy.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_great_helm_faceplate_01.nut -> .../scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_faceplate_01.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_great_helm_faceplate_02.nut -> .../scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_faceplate_02.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_great_helm_faceplate_heavy_01.nut -> .../scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_faceplate_heavy_01.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_great_helm_faceplate_heavy_02.nut -> .../scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_faceplate_heavy_02.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_great_helm_frogmouth.nut -> .../scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_frogmouth.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_great_helm_frogmouth_heavy.nut -> .../scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_frogmouth_heavy.nut`
  - `scripts/items/legend_helmets/helmets/crknight_faction_helm_great_helm_heavy.nut -> .../scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_heavy.nut`
  - `scripts/items/legend_helmets/hood/dryad_horns.nut -> .../scripts/items/legend_helmets/hood/ssu_dryad_horns.nut`
  - `scripts/items/legend_helmets/top/cr_helmet_ancient_beard_mask.nut -> .../scripts/items/legend_helmets/top/ssu_helmet_ancient_beard_mask.nut`
  - `scripts/items/legend_helmets/top/cr_helmet_ancient_mask.nut -> .../scripts/items/legend_helmets/top/ssu_helmet_ancient_mask.nut`
  - `scripts/items/legend_helmets/top/cr_named_mask.nut -> .../scripts/items/legend_helmets/top/ssu_named_mask.nut`
  - `scripts/items/legend_helmets/top/legend_helmet_barbarian_berserker.nut -> .../scripts/items/legend_helmets/top/ssu_helmet_barbarian_berserker.nut`
  - `scripts/items/legend_helmets/vanity/cr_adorned_closed_flat_top_with_mail_vanity.nut -> .../scripts/items/legend_helmets/vanity/ssu_adorned_closed_flat_top_with_mail_vanity.nut`
  - `scripts/items/legend_helmets/vanity/cr_adorned_heavy_vanity.nut -> .../scripts/items/legend_helmets/vanity/ssu_adorned_heavy_vanity.nut`
  - `scripts/items/legend_helmets/vanity/cr_death_knight_vanity.nut -> .../scripts/items/legend_helmets/vanity/ssu_death_knight_vanity.nut`
  - `scripts/items/legend_helmets/vanity/cr_southern_wrap_vanity.nut -> .../scripts/items/legend_helmets/vanity/ssu_southern_wrap_vanity.nut`
  - `scripts/items/legend_helmets/vanity/dryad_mask.nut -> .../scripts/items/legend_helmets/vanity/ssu_dryad_mask.nut`
  - `scripts/items/legend_helmets/vanity/hyena_helm.nut -> .../scripts/items/legend_helmets/vanity/ssu_hyena_helm.nut`
  - `scripts/items/legend_helmets/vanity/necro_lorekeeper_head.nut -> .../scripts/items/legend_helmets/vanity/ssu_necro_lorekeeper_head.nut`
  - `scripts/items/misc/anatomist/alp_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_alp_sequence_item.nut`
  - `scripts/items/misc/anatomist/demon_alp_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_demon_alp_sequence_item.nut`
  - `scripts/items/misc/anatomist/direwolf_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_direwolf_sequence_item.nut`
  - `scripts/items/misc/anatomist/goblin_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_goblin_sequence_item.nut`
  - `scripts/items/misc/anatomist/greenwood_schrat_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_greenwood_schrat_sequence_item.nut`
  - `scripts/items/misc/anatomist/lindwurm_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_lindwurm_sequence_item.nut`
  - `scripts/items/misc/anatomist/nachzehrer_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_nachzehrer_sequence_item.nut`
  - `scripts/items/misc/anatomist/necrosavant_lord_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_necro_necrosavant_lord_sequence_item.nut`
  - `scripts/items/misc/anatomist/necrosavant_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_necro_necrosavant_sequence_item.nut`
  - `scripts/items/misc/anatomist/orc_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_orc_sequence_item.nut`
  - `scripts/items/misc/anatomist/orc_warlord_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_orc_warlord_sequence_item.nut`
  - `scripts/items/misc/anatomist/redback_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_redback_sequence_item.nut`
  - `scripts/items/misc/anatomist/rock_unhold_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_rock_unhold_sequence_item.nut`
  - `scripts/items/misc/anatomist/schrat_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_schrat_sequence_item.nut`
  - `scripts/items/misc/anatomist/serpent_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_serpent_sequence_item.nut`
  - `scripts/items/misc/anatomist/skin_ghoul_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_skin_ghoul_sequence_item.nut`
  - `scripts/items/misc/anatomist/stollwurm_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_stollwurm_sequence_item.nut`
  - `scripts/items/misc/anatomist/unhold_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_unhold_sequence_item.nut`
  - `scripts/items/misc/anatomist/webknecht_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_webknecht_sequence_item.nut`
  - `scripts/items/misc/anatomist/white_direwolf_sequence_item.nut -> .../scripts/items/misc/anatomist/ssu_white_direwolf_sequence_item.nut`
  - `scripts/items/misc/necro_skeleton_potion.nut -> .../scripts/items/misc/ssu_necro_skeleton_potion.nut`
  - `scripts/items/misc/necro_zombie_potion.nut -> .../scripts/items/misc/ssu_necro_zombie_potion.nut`
  - `scripts/items/spawns/zombie_dog.nut -> .../scripts/items/spawns/ssu_necro_zombie_dog.nut`
  - `scripts/items/supplies/banquet_item.nut -> .../scripts/items/supplies/ssu_banquet_item.nut`
  - `scripts/items/supplies/salad_item.nut -> .../scripts/items/supplies/ssu_salad_item.nut`
  - `scripts/items/tools/acid_flask_item_02.nut -> .../scripts/items/tools/ssu_acid_flask_item_02.nut`
  - `scripts/items/weapons/advancedfirelance.nut -> .../scripts/items/weapons/ssu_advancedfirelance.nut`
  - `scripts/items/weapons/barbarians/crbarbarian_hammer.nut -> .../scripts/items/weapons/barbarians/ssu_barbarian_hammer.nut`
  - `scripts/items/weapons/barbarians/crbarbarian_mace.nut -> .../scripts/items/weapons/barbarians/ssu_barbarian_mace.nut`
  - `scripts/items/weapons/barbarians/twinaxes_t1.nut -> .../scripts/items/weapons/barbarians/ssu_twinaxes_t1.nut`
  - `scripts/items/weapons/barbarians/twinaxes_t2.nut -> .../scripts/items/weapons/barbarians/ssu_twinaxes_t2.nut`
  - `scripts/items/weapons/barbarians/twinaxes_t3.nut -> .../scripts/items/weapons/barbarians/ssu_twinaxes_t3.nut`
  - `scripts/items/weapons/barbarians/twincleavers_t1.nut -> .../scripts/items/weapons/barbarians/ssu_twincleavers_t1.nut`
  - `scripts/items/weapons/barbarians/twincleavers_t2.nut -> .../scripts/items/weapons/barbarians/ssu_twincleavers_t2.nut`
  - `scripts/items/weapons/crlongaxe.nut -> .../scripts/items/weapons/ssu_longaxe.nut`
  - `scripts/items/weapons/crpolehammer.nut -> .../scripts/items/weapons/ssu_polehammer.nut`
  - `scripts/items/weapons/crpolemace.nut -> .../scripts/items/weapons/ssu_polemace.nut`
  - `scripts/items/weapons/crranged_flail.nut -> .../scripts/items/weapons/ssu_ranged_flail.nut`
  - `scripts/items/weapons/crswordlance.nut -> .../scripts/items/weapons/ssu_swordlance.nut`
  - `scripts/items/weapons/dryad/dryad_bow.nut -> .../scripts/items/weapons/dryad/ssu_dryad_bow.nut`
  - `scripts/items/weapons/dryad/dryad_cleaver.nut -> .../scripts/items/weapons/dryad/ssu_dryad_cleaver.nut`
  - `scripts/items/weapons/dryad/dryad_flail.nut -> .../scripts/items/weapons/dryad/ssu_dryad_flail.nut`
  - `scripts/items/weapons/dryad/dryad_spear.nut -> .../scripts/items/weapons/dryad/ssu_dryad_spear.nut`
  - `scripts/items/weapons/dryad/dryad_staff.nut -> .../scripts/items/weapons/dryad/ssu_dryad_staff.nut`
  - `scripts/items/weapons/greenskins/cr_goblin_axe.nut -> .../scripts/items/weapons/greenskins/ssu_goblin_axe.nut`
  - `scripts/items/weapons/greenskins/cr_orc_mace.nut -> .../scripts/items/weapons/greenskins/ssu_orc_mace.nut`
  - `scripts/items/weapons/greenskins/cr_orc_spear.nut -> .../scripts/items/weapons/greenskins/ssu_orc_spear.nut`
  - `scripts/items/weapons/greenskins/cr_orc_staff.nut -> .../scripts/items/weapons/greenskins/ssu_orc_staff.nut`
  - `scripts/items/weapons/greenskins/cr_orc_sword.nut -> .../scripts/items/weapons/greenskins/ssu_orc_sword.nut`
  - `scripts/items/weapons/heavy_mining_pick.nut -> .../scripts/items/weapons/ssu_heavy_mining_pick.nut`
  - `scripts/items/weapons/legend_heavy_goedendag.nut -> .../scripts/items/weapons/ssu_heavy_goedendag.nut`
  - `scripts/items/weapons/named/cr_named_goedendag.nut -> .../scripts/items/weapons/named/ssu_named_goedendag.nut`
  - `scripts/items/weapons/named/cr_named_orc_axe_infantry.nut -> .../scripts/items/weapons/named/ssu_named_orc_axe_infantry.nut`
  - `scripts/items/weapons/named/cr_named_orc_hammer_2h.nut -> .../scripts/items/weapons/named/ssu_named_orc_hammer_2h.nut`
  - `scripts/items/weapons/named/cr_named_orc_mace_2h.nut -> .../scripts/items/weapons/named/ssu_named_orc_mace_2h.nut`
  - `scripts/items/weapons/named/cr_named_orc_sword_1h.nut -> .../scripts/items/weapons/named/ssu_named_orc_sword_1h.nut`
  - `scripts/items/weapons/named/cr_named_orc_sword_2h.nut -> .../scripts/items/weapons/named/ssu_named_orc_sword_2h.nut`
  - `scripts/items/weapons/named/legend_named_bastardsword.nut -> .../scripts/items/weapons/named/ssu_named_bastardsword.nut`
  - `scripts/items/weapons/named/named_fan_axe.nut -> .../scripts/items/weapons/named/ssu_named_fan_axe.nut`
  - `scripts/items/weapons/named/named_katar.nut -> .../scripts/items/weapons/named/ssu_named_katar.nut`
  - `scripts/items/weapons/named/named_spontoon.nut -> .../scripts/items/weapons/named/ssu_named_spontoon.nut`
  - `scripts/items/weapons/named/named_staff.nut -> .../scripts/items/weapons/named/ssu_named_staff.nut`
  - `scripts/items/weapons/named/named_twinaxes.nut -> .../scripts/items/weapons/named/ssu_named_twinaxes.nut`
  - `scripts/items/weapons/named/named_twincleavers.nut -> .../scripts/items/weapons/named/ssu_named_twincleavers.nut`
  - `scripts/items/weapons/necro_lorekeeper_book.nut -> .../scripts/items/weapons/ssu_necro_lorekeeper_book.nut`
  - `scripts/items/weapons/spontoon01.nut -> .../scripts/items/weapons/ssu_spontoon01.nut`
  - `scripts/items/weapons/spontoon02.nut -> .../scripts/items/weapons/ssu_spontoon02.nut`
  - `scripts/items/weapons/spontoon03.nut -> .../scripts/items/weapons/ssu_spontoon03.nut`
  - `scripts/scenarios/world/lone_wolf_easy_scenario.nut -> .../scripts/scenarios/world/ssu_lone_wolf_easy_scenario.nut`
  - `scripts/scenarios/world/necro_lorekeeper_scenario.nut -> .../scripts/scenarios/world/ssu_necro_lorekeeper_scenario.nut`
  - `scripts/scenarios/world/sellswords_scenario.nut -> .../scripts/scenarios/world/ssu_sellswords_scenario.nut`
  - `scripts/skills/actives/banner_wave.nut -> .../scripts/skills/actives/ssu_banner_wave.nut`
  - `scripts/skills/actives/cr_clarity_skill.nut -> .../scripts/skills/actives/ssu_clarity_skill.nut`
  - `scripts/skills/actives/cr_hook_skill.nut -> .../scripts/skills/actives/ssu_hook_skill.nut`
  - `scripts/skills/actives/cr_overwhelm_attack.nut -> .../scripts/skills/actives/ssu_overwhelm_attack.nut`
  - `scripts/skills/actives/crrapidmarch_skill.nut -> .../scripts/skills/actives/ssu_rapidmarch_skill.nut`
  - `scripts/skills/actives/crstaff_sweep.nut -> .../scripts/skills/actives/ssu_staff_sweep.nut`
  - `scripts/skills/actives/crstamina_skill.nut -> .../scripts/skills/actives/ssu_stamina_skill.nut`
  - `scripts/skills/actives/crstrike.nut -> .../scripts/skills/actives/ssu_strike.nut`
  - `scripts/skills/actives/crwhip.nut -> .../scripts/skills/actives/ssu_whip.nut`
  - `scripts/skills/actives/earth_hammer_smite_skill.nut -> .../scripts/skills/actives/ssu_earth_hammer_smite_skill.nut`
  - `scripts/skills/actives/forest_blessing.nut -> .../scripts/skills/actives/ssu_dryad_forest_blessing.nut`
  - `scripts/skills/actives/ghost_collect_fragment_skill.nut -> .../scripts/skills/actives/ssu_necro_ghost_collect_fragment_skill.nut`
  - `scripts/skills/actives/ghost_teleport_skill.nut -> .../scripts/skills/actives/ssu_necro_ghost_teleport_skill.nut`
  - `scripts/skills/actives/howl_player.nut -> .../scripts/skills/actives/ssu_howl_player.nut`
  - `scripts/skills/actives/jab.nut -> .../scripts/skills/actives/ssu_jab.nut`
  - `scripts/skills/actives/kuangzhanshinuhou.nut -> .../scripts/skills/actives/ssu_berserker_roar.nut`
  - `scripts/skills/actives/mod_banshee_scream.nut -> .../scripts/skills/actives/ssu_necro_banshee_scream.nut`
  - `scripts/skills/actives/mod_ghost_phase_through.nut -> .../scripts/skills/actives/ssu_necro_ghost_phase_through.nut`
  - `scripts/skills/actives/mod_ghost_possess.nut -> .../scripts/skills/actives/ssu_necro_ghost_possess.nut`
  - `scripts/skills/actives/mod_horrific_scream.nut -> .../scripts/skills/actives/ssu_necro_horrific_scream.nut`
  - `scripts/skills/actives/mod_insect_breath.nut -> .../scripts/skills/actives/ssu_necro_insect_breath.nut`
  - `scripts/skills/actives/mod_raise_all_undead.nut -> .../scripts/skills/actives/ssu_necro_raise_all_undead.nut`
  - `scripts/skills/actives/mod_summon_skeleton.nut -> .../scripts/skills/actives/ssu_necro_summon_skeleton.nut`
  - `scripts/skills/actives/mod_summon_zombie.nut -> .../scripts/skills/actives/ssu_necro_summon_zombie.nut`
  - `scripts/skills/actives/mod_summon_zombie_dog.nut -> .../scripts/skills/actives/ssu_necro_summon_zombie_dog.nut`
  - `scripts/skills/actives/natural_regrowth.nut -> .../scripts/skills/actives/ssu_dryad_natural_regrowth.nut`
  - `scripts/skills/actives/summon_dryad_lindy.nut -> .../scripts/skills/actives/ssu_dryad_summon_lindy.nut`
  - `scripts/skills/actives/summon_dryad_snake.nut -> .../scripts/skills/actives/ssu_dryad_summon_snake.nut`
  - `scripts/skills/actives/summon_dryad_unhold.nut -> .../scripts/skills/actives/ssu_dryad_summon_unhold.nut`
  - `scripts/skills/actives/summon_dryad_wolf.nut -> .../scripts/skills/actives/ssu_dryad_summon_wolf.nut`
  - `scripts/skills/actives/throw_acid_flask_02.nut -> .../scripts/skills/actives/ssu_throw_acid_flask_02.nut`
  - `scripts/skills/actives/throw_net_free.nut -> .../scripts/skills/actives/ssu_throw_net_free.nut`
  - `scripts/skills/actives/twinaxes_1.nut -> .../scripts/skills/actives/ssu_twinaxes_1.nut`
  - `scripts/skills/actives/twinaxes_2.nut -> .../scripts/skills/actives/ssu_twinaxes_2.nut`
  - `scripts/skills/actives/twincleavers_1.nut -> .../scripts/skills/actives/ssu_twincleavers_1.nut`
  - `scripts/skills/actives/twincleavers_2.nut -> .../scripts/skills/actives/ssu_twincleavers_2.nut`
  - `scripts/skills/actives/zcr_charge.nut -> .../scripts/skills/actives/ssu_charge.nut`
  - `scripts/skills/backgrounds/crsellsword_background.nut -> .../scripts/skills/backgrounds/ssu_sellsword_background.nut`
  - `scripts/skills/backgrounds/necro_ancient_auxiliary.nut -> .../scripts/skills/backgrounds/ssu_necro_ancient_auxiliary.nut`
  - `scripts/skills/backgrounds/necro_ancient_honour_guard.nut -> .../scripts/skills/backgrounds/ssu_necro_ancient_honour_guard.nut`
  - `scripts/skills/backgrounds/necro_ancient_legionary.nut -> .../scripts/skills/backgrounds/ssu_necro_ancient_legionary.nut`
  - `scripts/skills/backgrounds/necro_banshee.nut -> .../scripts/skills/backgrounds/ssu_necro_banshee.nut`
  - `scripts/skills/backgrounds/necro_embalmbed_priest.nut -> .../scripts/skills/backgrounds/ssu_necro_embalmbed_priest.nut`
  - `scripts/skills/backgrounds/necro_embalmbed_slave.nut -> .../scripts/skills/backgrounds/ssu_necro_embalmbed_slave.nut`
  - `scripts/skills/backgrounds/necro_embalmbed_soldier.nut -> .../scripts/skills/backgrounds/ssu_necro_embalmbed_soldier.nut`
  - `scripts/skills/backgrounds/necro_fallen_hero.nut -> .../scripts/skills/backgrounds/ssu_necro_fallen_hero.nut`
  - `scripts/skills/backgrounds/necro_ghost.nut -> .../scripts/skills/backgrounds/ssu_necro_ghost.nut`
  - `scripts/skills/backgrounds/necro_lorekeeper.nut -> .../scripts/skills/backgrounds/ssu_necro_lorekeeper.nut`
  - `scripts/skills/backgrounds/necro_necrosavant.nut -> .../scripts/skills/backgrounds/ssu_necro_necrosavant.nut`
  - `scripts/skills/backgrounds/necro_skeledog.nut -> .../scripts/skills/backgrounds/ssu_necro_skeledog.nut`
  - `scripts/skills/backgrounds/necro_zombie.nut -> .../scripts/skills/backgrounds/ssu_necro_zombie.nut`
  - `scripts/skills/effects/acid_effect_strong.nut -> .../scripts/skills/effects/ssu_acid_effect_strong.nut`
  - `scripts/skills/effects/adrenaline_consequntial_effect.nut -> .../scripts/skills/effects/ssu_adrenaline_consequential_effect.nut`
  - `scripts/skills/effects/bleeding_arrows_effect.nut -> .../scripts/skills/effects/ssu_bleeding_arrows_effect.nut`
  - `scripts/skills/effects/crFoB_effect.nut -> .../scripts/skills/effects/ssu_fob_effect.nut`
  - `scripts/skills/effects/crReachadvantage_effect.nut -> .../scripts/skills/effects/ssu_reachadvantage_effect.nut`
  - `scripts/skills/effects/cr_bandage_effect.nut -> .../scripts/skills/effects/ssu_bandage_effect.nut`
  - `scripts/skills/effects/cr_clarity_effect.nut -> .../scripts/skills/effects/ssu_clarity_effect.nut`
  - `scripts/skills/effects/cr_clarity_effect_permanent.nut -> .../scripts/skills/effects/ssu_clarity_effect_permanent.nut`
  - `scripts/skills/effects/cr_consecrated_effect.nut -> .../scripts/skills/effects/ssu_consecrated_effect.nut`
  - `scripts/skills/effects/cr_houndmaster_effect.nut -> .../scripts/skills/effects/ssu_houndmaster_effect.nut`
  - `scripts/skills/effects/cr_redback_potion_effect.nut -> .../scripts/skills/effects/ssu_redback_potion_effect.nut`
  - `scripts/skills/effects/cr_smackdown_effect.nut -> .../scripts/skills/effects/ssu_smackdown_effect.nut`
  - `scripts/skills/effects/crbolstered_effect.nut -> .../scripts/skills/effects/ssu_bolstered_effect.nut`
  - `scripts/skills/effects/crdistracted_effect.nut -> .../scripts/skills/effects/ssu_distracted_effect.nut`
  - `scripts/skills/effects/crfearsome_effect.nut -> .../scripts/skills/effects/ssu_fearsome_effect.nut`
  - `scripts/skills/effects/crmeleeskill_effect.nut -> .../scripts/skills/effects/ssu_meleeskill_effect.nut`
  - `scripts/skills/effects/crrapidmarch_effect.nut -> .../scripts/skills/effects/ssu_rapidmarch_effect.nut`
  - `scripts/skills/effects/crwhipped_effect.nut -> .../scripts/skills/effects/ssu_whipped_effect.nut`
  - `scripts/skills/effects/dryad_guardian_effect.nut -> .../scripts/skills/effects/ssu_dryad_guardian_effect.nut`
  - `scripts/skills/effects/flaming_arrows_effect.nut -> .../scripts/skills/effects/ssu_flaming_arrows_effect.nut`
  - `scripts/skills/effects/forest_blessing_effect.nut -> .../scripts/skills/effects/ssu_dryad_forest_blessing_effect.nut`
  - `scripts/skills/effects/freezing_arrows_effect.nut -> .../scripts/skills/effects/ssu_freezing_arrows_effect.nut`
  - `scripts/skills/effects/kuangzhanshinuhou_effect.nut -> .../scripts/skills/effects/ssu_berserker_roar_effect.nut`
  - `scripts/skills/effects/legend_steps_guided_temp.nut -> .../scripts/skills/effects/ssu_steps_guided_temp.nut`
  - `scripts/skills/effects/lorekeeper_skull_spawn_effect.nut -> .../scripts/skills/effects/ssu_necro_lorekeeper_skull_spawn_effect.nut`
  - `scripts/skills/effects/mod_ghost_possessed_effect.nut -> .../scripts/skills/effects/ssu_necro_ghost_possessed_effect.nut`
  - `scripts/skills/effects/phantom_strike_effect.nut -> .../scripts/skills/effects/ssu_phantom_strike_effect.nut`
  - `scripts/skills/effects/player_levitate.nut -> .../scripts/skills/effects/ssu_player_levitate.nut`
  - `scripts/skills/effects/poisoned_arrows_effect.nut -> .../scripts/skills/effects/ssu_poisoned_arrows_effect.nut`
  - `scripts/skills/effects/ptr_armor_fatigue_recovery_effect.nut -> .../scripts/skills/effects/ssu_armor_fatigue_recovery_effect.nut`
  - `scripts/skills/effects/valor_effect.nut -> .../scripts/skills/effects/ssu_valor_effect.nut`
  - `scripts/skills/effects_world/croath_effect.nut -> .../scripts/skills/effects_world/ssu_oath_effect.nut`
  - `scripts/skills/injury_permanent/missing_head_injury.nut -> .../scripts/skills/injury_permanent/ssu_missing_head_injury.nut`
  - `scripts/skills/perks/dryad_forest_blessing.nut -> .../scripts/skills/perks/perk_ssu_dryad_forest_blessing.nut`
  - `scripts/skills/perks/dryad_natural_regrowth.nut -> .../scripts/skills/perks/perk_ssu_dryad_natural_regrowth.nut`
  - `scripts/skills/perks/dryad_summon_lindwurm.nut -> .../scripts/skills/perks/perk_ssu_dryad_summon_lindwurm.nut`
  - `scripts/skills/perks/dryad_summon_snake.nut -> .../scripts/skills/perks/perk_ssu_dryad_summon_snake.nut`
  - `scripts/skills/perks/dryad_summon_unhold.nut -> .../scripts/skills/perks/perk_ssu_dryad_summon_unhold.nut`
  - `scripts/skills/perks/dryad_summon_wolf.nut -> .../scripts/skills/perks/perk_ssu_dryad_summon_wolf.nut`
  - `scripts/skills/perks/perk_ancient_knowledge.nut -> .../scripts/skills/perks/perk_ssu_necro_ancient_knowledge.nut`
  - `scripts/skills/perks/perk_armor_mastery_cloth.nut -> .../scripts/skills/perks/perk_ssu_armor_mastery_cloth.nut`
  - `scripts/skills/perks/perk_armor_mastery_heavy.nut -> .../scripts/skills/perks/perk_ssu_armor_mastery_heavy.nut`
  - `scripts/skills/perks/perk_armor_mastery_light.nut -> .../scripts/skills/perks/perk_ssu_armor_mastery_light.nut`
  - `scripts/skills/perks/perk_armor_mastery_medium.nut -> .../scripts/skills/perks/perk_ssu_armor_mastery_medium.nut`
  - `scripts/skills/perks/perk_crAudaciouscharge.nut -> .../scripts/skills/perks/perk_ssu_audaciouscharge.nut`
  - `scripts/skills/perks/perk_crBackswing.nut -> .../scripts/skills/perks/perk_ssu_backswing.nut`
  - `scripts/skills/perks/perk_crBattlerhaposdy.nut -> .../scripts/skills/perks/perk_ssu_battlerhaposdy.nut`
  - `scripts/skills/perks/perk_crBlockmaster.nut -> .../scripts/skills/perks/perk_ssu_blockmaster.nut`
  - `scripts/skills/perks/perk_crBlocknormal.nut -> .../scripts/skills/perks/perk_ssu_blocknormal.nut`
  - `scripts/skills/perks/perk_crBlockskilled.nut -> .../scripts/skills/perks/perk_ssu_blockskilled.nut`
  - `scripts/skills/perks/perk_crBruiser.nut -> .../scripts/skills/perks/perk_ssu_bruiser.nut`
  - `scripts/skills/perks/perk_crClarity.nut -> .../scripts/skills/perks/perk_ssu_clarity.nut`
  - `scripts/skills/perks/perk_crDiscipline.nut -> .../scripts/skills/perks/perk_ssu_discipline.nut`
  - `scripts/skills/perks/perk_crFoB.nut -> .../scripts/skills/perks/perk_ssu_fob.nut`
  - `scripts/skills/perks/perk_crFurinkazan.nut -> .../scripts/skills/perks/perk_ssu_furinkazan.nut`
  - `scripts/skills/perks/perk_crGrandslam.nut -> .../scripts/skills/perks/perk_ssu_grandslam.nut`
  - `scripts/skills/perks/perk_crGuardian.nut -> .../scripts/skills/perks/perk_ssu_guardian.nut`
  - `scripts/skills/perks/perk_crHackSPM.nut -> .../scripts/skills/perks/perk_ssu_hack_spm.nut`
  - `scripts/skills/perks/perk_crHonorheritage.nut -> .../scripts/skills/perks/perk_ssu_honorheritage.nut`
  - `scripts/skills/perks/perk_crIronsideweak.nut -> .../scripts/skills/perks/perk_ssu_ironsideweak.nut`
  - `scripts/skills/perks/perk_crNavigator.nut -> .../scripts/skills/perks/perk_ssu_navigator.nut`
  - `scripts/skills/perks/perk_crParthianshot.nut -> .../scripts/skills/perks/perk_ssu_parthianshot.nut`
  - `scripts/skills/perks/perk_crPerseverance.nut -> .../scripts/skills/perks/perk_ssu_perseverance.nut`
  - `scripts/skills/perks/perk_crRapidmarch.nut -> .../scripts/skills/perks/perk_ssu_rapidmarch.nut`
  - `scripts/skills/perks/perk_crRavager.nut -> .../scripts/skills/perks/perk_ssu_ravager.nut`
  - `scripts/skills/perks/perk_crReachadvantage.nut -> .../scripts/skills/perks/perk_ssu_reachadvantage.nut`
  - `scripts/skills/perks/perk_crSignaturemove.nut -> .../scripts/skills/perks/perk_ssu_signaturemove.nut`
  - `scripts/skills/perks/perk_crTiC.nut -> .../scripts/skills/perks/perk_ssu_tic.nut`
  - `scripts/skills/perks/perk_crTotalcover.nut -> .../scripts/skills/perks/perk_ssu_totalcover.nut`
  - `scripts/skills/perks/perk_crTrumpcard.nut -> .../scripts/skills/perks/perk_ssu_trumpcard.nut`
  - `scripts/skills/perks/perk_crbeforethestorm.nut -> .../scripts/skills/perks/perk_ssu_beforethestorm.nut`
  - `scripts/skills/perks/perk_crbravery.nut -> .../scripts/skills/perks/perk_ssu_bravery.nut`
  - `scripts/skills/perks/perk_crhitpoints.nut -> .../scripts/skills/perks/perk_ssu_hitpoints.nut`
  - `scripts/skills/perks/perk_crinitiative.nut -> .../scripts/skills/perks/perk_ssu_initiative.nut`
  - `scripts/skills/perks/perk_crirresistibleimpulse.nut -> .../scripts/skills/perks/perk_ssu_irresistibleimpulse.nut`
  - `scripts/skills/perks/perk_crmeleeskill.nut -> .../scripts/skills/perks/perk_ssu_meleeskill.nut`
  - `scripts/skills/perks/perk_crrangeddefense.nut -> .../scripts/skills/perks/perk_ssu_rangeddefense.nut`
  - `scripts/skills/perks/perk_crrangedskill.nut -> .../scripts/skills/perks/perk_ssu_rangedskill.nut`
  - `scripts/skills/perks/perk_crresilient.nut -> .../scripts/skills/perks/perk_ssu_resilient.nut`
  - `scripts/skills/perks/perk_crretrofithooks.nut -> .../scripts/skills/perks/perk_ssu_retrofithooks.nut`
  - `scripts/skills/perks/perk_crstamina.nut -> .../scripts/skills/perks/perk_ssu_stamina.nut`
  - `scripts/skills/perks/perk_ghost_ghastly_touch.nut -> .../scripts/skills/perks/perk_ssu_necro_ghost_ghastly_touch.nut`
  - `scripts/skills/perks/perk_ghost_phase.nut -> .../scripts/skills/perks/perk_ssu_necro_ghost_phase.nut`
  - `scripts/skills/perks/perk_ghost_soul_eater.nut -> .../scripts/skills/perks/perk_ssu_necro_ghost_soul_eater.nut`
  - `scripts/skills/perks/perk_ghost_spectral_body.nut -> .../scripts/skills/perks/perk_ssu_necro_ghost_spectral_body.nut`
  - `scripts/skills/perks/perk_ghost_vanish.nut -> .../scripts/skills/perks/perk_ssu_necro_ghost_vanish.nut`
  - `scripts/skills/perks/perk_mummy_cursed_body.nut -> .../scripts/skills/perks/perk_ssu_necro_mummy_cursed_body.nut`
  - `scripts/skills/perks/perk_mummy_insect_breath.nut -> .../scripts/skills/perks/perk_ssu_necro_mummy_insect_breath.nut`
  - `scripts/skills/perks/perk_skeleton_harden_bone.nut -> .../scripts/skills/perks/perk_ssu_necro_skeleton_harden.nut`
  - `scripts/skills/perks/perk_skeleton_reconstruction.nut -> .../scripts/skills/perks/perk_ssu_necro_skeleton_reconstruction.nut`
  - `scripts/skills/perks/perk_summon_skeleton.nut -> .../scripts/skills/perks/perk_ssu_necro_summon_skeleton.nut`
  - `scripts/skills/perks/perk_summon_zombie.nut -> .../scripts/skills/perks/perk_ssu_necro_summon_zombie.nut`
  - `scripts/skills/perks/perk_summon_zombie_dog.nut -> .../scripts/skills/perks/perk_ssu_necro_summon_zombie_dog.nut`
  - `scripts/skills/perks/perk_zombie_fallen_hero.nut -> .../scripts/skills/perks/perk_ssu_necro_zombie_fallen_hero.nut`
  - `scripts/skills/perks/perk_zombie_feasting_bite.nut -> .../scripts/skills/perks/perk_ssu_necro_zombie_feasting.nut`
  - `scripts/skills/perks/perk_zombie_infectious_bite.nut -> .../scripts/skills/perks/perk_ssu_necro_zombie_infectious.nut`
  - `scripts/skills/perks/perk_zombie_puppet.nut -> .../scripts/skills/perks/perk_ssu_necro_zombie_puppet.nut`
  - `scripts/skills/perks/perk_zombie_undying.nut -> .../scripts/skills/perks/perk_ssu_necro_zombie_undying.nut`
  - `scripts/skills/racial/direwolf_player_racial.nut -> .../scripts/skills/racial/ssu_direwolf_player_racial.nut`
  - `scripts/skills/racial/dryad_racial.nut -> .../scripts/skills/racial/ssu_dryad_racial.nut`
  - `scripts/skills/racial/fallen_hero_racial.nut -> .../scripts/skills/racial/ssu_necro_fallen_hero_racial.nut`
  - `scripts/skills/racial/ghastly_touch_racial.nut -> .../scripts/skills/racial/ssu_necro_ghastly_touch_racial.nut`
  - `scripts/skills/racial/ghost_boss_stats_changer.nut -> .../scripts/skills/racial/ssu_necro_ghost_boss_stats_changer.nut`
  - `scripts/skills/racial/ghost_knight_boss_racial.nut -> .../scripts/skills/racial/ssu_necro_ghost_knight_boss_racial.nut`
  - `scripts/skills/traits/dryad_thorns_trait.nut -> .../scripts/skills/traits/ssu_dryad_thorns_trait.nut`
  - `mod_sellswords/config/a_sellswords_character_names.nut -> .../mod_sellswords/config/ssu_a_character_names.nut`
  - `mod_sellswords/config/a_sellswords_global.nut -> .../mod_sellswords/config/ssu_a_global.nut`
  - `mod_sellswords/config/a_sellswords_spawn_troops.nut -> .../mod_sellswords/config/ssu_a_spawn_troops.nut`
  - `mod_sellswords/config/ai.nut -> .../mod_sellswords/config/ssu_ai.nut`
  - `mod_sellswords/config/chiru_armors.nut -> .../mod_sellswords/config/ssu_armors.nut`
  - `mod_sellswords/config/chiru_helmets.nut -> .../mod_sellswords/config/ssu_helmets.nut`
  - `mod_sellswords/config/dryad_armors.nut -> .../mod_sellswords/config/ssu_dryad_armors.nut`
  - `mod_sellswords/config/dryad_sprite_table.nut -> .../mod_sellswords/config/ssu_dryad_sprite_table.nut`
  - `mod_sellswords/config/faction_sellswords.nut -> .../mod_sellswords/config/ssu_faction_sellswords.nut`
  - `mod_sellswords/config/factions.nut -> .../mod_sellswords/config/ssu_factions.nut`
  - `mod_sellswords/config/items.nut -> .../mod_sellswords/config/ssu_items.nut`
  - `mod_sellswords/config/necro_armors.nut -> .../mod_sellswords/config/ssu_necro_armors.nut`
  - `mod_sellswords/config/necro_consts.nut -> .../mod_sellswords/config/ssu_necro_consts.nut`
  - `mod_sellswords/config/necro_item_types.nut -> .../mod_sellswords/config/ssu_necro_item_types.nut`
  - `mod_sellswords/config/necro_loot.nut -> .../mod_sellswords/config/ssu_necro_loot.nut`
  - `mod_sellswords/config/necro_perk_defs.nut -> .../mod_sellswords/config/ssu_necro_perk_defs.nut`
  - `mod_sellswords/config/necro_perk_trees.nut -> .../mod_sellswords/config/ssu_necro_perk_trees.nut`
  - `mod_sellswords/config/sequence_logic.nut -> .../mod_sellswords/config/ssu_sequence_logic.nut`
  - `mod_sellswords/config/spawnlist_bandits.nut -> .../mod_sellswords/config/ssu_spawnlist_bandits.nut`
  - `mod_sellswords/config/spawnlist_barbarians.nut -> .../mod_sellswords/config/ssu_spawnlist_barbarians.nut`
  - `mod_sellswords/config/spawnlist_dryad.nut -> .../mod_sellswords/config/ssu_spawnlist_dryad.nut`
  - `mod_sellswords/config/spawnlist_goblins.nut -> .../mod_sellswords/config/ssu_spawnlist_goblins.nut`
  - `mod_sellswords/config/spawnlist_greenskin_invasion.nut -> .../mod_sellswords/config/ssu_spawnlist_greenskin_invasion.nut`
  - `mod_sellswords/config/spawnlist_nobles.nut -> .../mod_sellswords/config/ssu_spawnlist_nobles.nut`
  - `mod_sellswords/config/spawnlist_nomads.nut -> .../mod_sellswords/config/ssu_spawnlist_nomads.nut`
  - `mod_sellswords/config/spawnlist_orc.nut -> .../mod_sellswords/config/ssu_spawnlist_orc.nut`
  - `mod_sellswords/config/spawnlist_southern.nut -> .../mod_sellswords/config/ssu_spawnlist_southern.nut`
  - `mod_sellswords/config/spawnlist_zombies.nut -> .../mod_sellswords/config/ssu_spawnlist_zombies.nut`
  - `mod_sellswords/config/strings.nut -> .../mod_sellswords/config/ssu_strings.nut`
  - `mod_sellswords/config/tu_armors.nut -> .../mod_sellswords/config/ssu_armors_extra.nut`
  - `mod_sellswords/config/tu_helmets.nut -> .../mod_sellswords/config/ssu_helmets_extra.nut`
  - `mod_sellswords/config/y_perk_defs.nut -> .../mod_sellswords/config/ssu_y_perk_defs.nut`
  - `mod_sellswords/config/z_background_perks.nut -> .../mod_sellswords/config/ssu_z_background_perks.nut`
  - `mod_sellswords/config/z_perks_tree_special_no_ptr.nut -> .../mod_sellswords/config/ssu_z_perks_tree_special.nut`
  - `mod_sellswords/config/z_spawnlist_chiruunit.nut -> .../mod_sellswords/config/ssu_z_spawnlist_units.nut`
  - `mod_sellswords/config/z_spawnlist_enhancedunit.nut -> .../mod_sellswords/config/ssu_z_spawnlist_enhanced_units.nut`
  - `gfx/ui/perks/crAudaciouscharge.png -> .../gfx/ui/perks/ssu_audaciouscharge.png`
  - `gfx/ui/perks/crAudaciouscharge_bw.png -> .../gfx/ui/perks/ssu_audaciouscharge_bw.png`
  - `gfx/ui/perks/crBackswing.png -> .../gfx/ui/perks/ssu_backswing.png`
  - `gfx/ui/perks/crBackswing_bw.png -> .../gfx/ui/perks/ssu_backswing_bw.png`
  - `gfx/ui/perks/crBattlerhaposdy.png -> .../gfx/ui/perks/ssu_battlerhaposdy.png`
  - `gfx/ui/perks/crBattlerhaposdy_bw.png -> .../gfx/ui/perks/ssu_battlerhaposdy_bw.png`
  - `gfx/ui/perks/crBlocknormal.png -> .../gfx/ui/perks/ssu_blocknormal.png`
  - `gfx/ui/perks/crBlocknormal_bw.png -> .../gfx/ui/perks/ssu_blocknormal_bw.png`
  - `gfx/ui/perks/crBruiser.png -> .../gfx/ui/perks/ssu_bruiser.png`
  - `gfx/ui/perks/crBruiser_bw.png -> .../gfx/ui/perks/ssu_bruiser_bw.png`
  - `gfx/ui/perks/crClarity.png -> .../gfx/ui/perks/ssu_clarity.png`
  - `gfx/ui/perks/crClarity_bw.png -> .../gfx/ui/perks/ssu_clarity_bw.png`
  - `gfx/ui/perks/crDiscipline.png -> .../gfx/ui/perks/ssu_discipline.png`
  - `gfx/ui/perks/crDiscipline_bw.png -> .../gfx/ui/perks/ssu_discipline_bw.png`
  - `gfx/ui/perks/crFoB.png -> .../gfx/ui/perks/ssu_fob.png`
  - `gfx/ui/perks/crFoB_bw.png -> .../gfx/ui/perks/ssu_fob_bw.png`
  - `gfx/ui/perks/crFurinkazan.png -> .../gfx/ui/perks/ssu_furinkazan.png`
  - `gfx/ui/perks/crFurinkazan_bw.png -> .../gfx/ui/perks/ssu_furinkazan_bw.png`
  - `gfx/ui/perks/crGrandslam.png -> .../gfx/ui/perks/ssu_grandslam.png`
  - `gfx/ui/perks/crGrandslam_bw.png -> .../gfx/ui/perks/ssu_grandslam_bw.png`
  - `gfx/ui/perks/crGuardian.png -> .../gfx/ui/perks/ssu_guardian.png`
  - `gfx/ui/perks/crGuardian_bw.png -> .../gfx/ui/perks/ssu_guardian_bw.png`
  - `gfx/ui/perks/crHackSPM.png -> .../gfx/ui/perks/ssu_hack_spm.png`
  - `gfx/ui/perks/crHackSPM_bw.png -> .../gfx/ui/perks/ssu_hack_spm_bw.png`
  - `gfx/ui/perks/crHonorheritage.png -> .../gfx/ui/perks/ssu_honorheritage.png`
  - `gfx/ui/perks/crHonorheritage_bw.png -> .../gfx/ui/perks/ssu_honorheritage_bw.png`
  - `gfx/ui/perks/crNavigator.png -> .../gfx/ui/perks/ssu_navigator.png`
  - `gfx/ui/perks/crNavigator_bw.png -> .../gfx/ui/perks/ssu_navigator_bw.png`
  - `gfx/ui/perks/crPerseverance.png -> .../gfx/ui/perks/ssu_perseverance.png`
  - `gfx/ui/perks/crPerseverance_bw.png -> .../gfx/ui/perks/ssu_perseverance_bw.png`
  - `gfx/ui/perks/crSignaturemove.png -> .../gfx/ui/perks/ssu_signaturemove.png`
  - `gfx/ui/perks/crSignaturemove_bw.png -> .../gfx/ui/perks/ssu_signaturemove_bw.png`
  - `gfx/ui/perks/crSpecialize_ca.png -> .../gfx/ui/perks/ssu_armor_mastery_cloth.png`
  - `gfx/ui/perks/crSpecialize_ca_bw.png -> .../gfx/ui/perks/ssu_armor_mastery_cloth_bw.png`
  - `gfx/ui/perks/crSpecialize_ha.png -> .../gfx/ui/perks/ssu_armor_mastery_heavy.png`
  - `gfx/ui/perks/crSpecialize_ha_bw.png -> .../gfx/ui/perks/ssu_armor_mastery_heavy_bw.png`
  - `gfx/ui/perks/crSpecialize_la.png -> .../gfx/ui/perks/ssu_armor_mastery_light.png`
  - `gfx/ui/perks/crSpecialize_la_bw.png -> .../gfx/ui/perks/ssu_armor_mastery_light_bw.png`
  - `gfx/ui/perks/crSpecialize_ma.png -> .../gfx/ui/perks/ssu_armor_mastery_medium.png`
  - `gfx/ui/perks/crSpecialize_ma_bw.png -> .../gfx/ui/perks/ssu_armor_mastery_medium_bw.png`
  - `gfx/ui/perks/crTiC.png -> .../gfx/ui/perks/ssu_tic.png`
  - `gfx/ui/perks/crTiC_bw.png -> .../gfx/ui/perks/ssu_tic_bw.png`
  - `gfx/ui/perks/crTotalcover.png -> .../gfx/ui/perks/ssu_totalcover.png`
  - `gfx/ui/perks/crTotalcover_bw.png -> .../gfx/ui/perks/ssu_totalcover_bw.png`
  - `gfx/ui/perks/crbeforethestorm.png -> .../gfx/ui/perks/ssu_beforethestorm.png`
  - `gfx/ui/perks/crbeforethestorm_bw.png -> .../gfx/ui/perks/ssu_beforethestorm_bw.png`
  - `gfx/ui/perks/crbravery.png -> .../gfx/ui/perks/ssu_bravery.png`
  - `gfx/ui/perks/crbravery_bw.png -> .../gfx/ui/perks/ssu_bravery_bw.png`
  - `gfx/ui/perks/crhitpoints.png -> .../gfx/ui/perks/ssu_hitpoints.png`
  - `gfx/ui/perks/crhitpoints_bw.png -> .../gfx/ui/perks/ssu_hitpoints_bw.png`
  - `gfx/ui/perks/crinitiative.png -> .../gfx/ui/perks/ssu_initiative.png`
  - `gfx/ui/perks/crinitiative_bw.png -> .../gfx/ui/perks/ssu_initiative_bw.png`
  - `gfx/ui/perks/crirresistibleimpulse.png -> .../gfx/ui/perks/ssu_irresistibleimpulse.png`
  - `gfx/ui/perks/crirresistibleimpulse_bw.png -> .../gfx/ui/perks/ssu_irresistibleimpulse_bw.png`
  - `gfx/ui/perks/crmeleeskill.png -> .../gfx/ui/perks/ssu_meleeskill.png`
  - `gfx/ui/perks/crmeleeskill_bw.png -> .../gfx/ui/perks/ssu_meleeskill_bw.png`
  - `gfx/ui/perks/crrangeddefense.png -> .../gfx/ui/perks/ssu_rangeddefense.png`
  - `gfx/ui/perks/crrangeddefense_bw.png -> .../gfx/ui/perks/ssu_rangeddefense_bw.png`
  - `gfx/ui/perks/crrangedskill.png -> .../gfx/ui/perks/ssu_rangedskill.png`
  - `gfx/ui/perks/crrangedskill_bw.png -> .../gfx/ui/perks/ssu_rangedskill_bw.png`
  - `gfx/ui/perks/crrapidmarch.png -> .../gfx/ui/perks/ssu_rapidmarch.png`
  - `gfx/ui/perks/crrapidmarch_bw.png -> .../gfx/ui/perks/ssu_rapidmarch_bw.png`
  - `gfx/ui/perks/crresilient.png -> .../gfx/ui/perks/ssu_resilient.png`
  - `gfx/ui/perks/crresilient_bw.png -> .../gfx/ui/perks/ssu_resilient_bw.png`
  - `gfx/ui/perks/crretrofithooks.png -> .../gfx/ui/perks/ssu_retrofithooks.png`
  - `gfx/ui/perks/crretrofithooks_bw.png -> .../gfx/ui/perks/ssu_retrofithooks_bw.png`
  - `gfx/ui/perks/crstamina.png -> .../gfx/ui/perks/ssu_stamina.png`
  - `gfx/ui/perks/crstamina_bw.png -> .../gfx/ui/perks/ssu_stamina_bw.png`
  - `gfx/ui/perks/perk_ancient_knowledge.png -> .../gfx/ui/perks/ssu_necro_ancient_knowledge.png`
  - `gfx/ui/perks/perk_ancient_knowledge_sw.png -> .../gfx/ui/perks/ssu_necro_ancient_knowledge_bw.png`
  - `gfx/ui/perks/perk_dryad_summon_lindy.png -> .../gfx/ui/perks/ssu_dryad_summon_lindwurm.png`
  - `gfx/ui/perks/perk_dryad_summon_lindy_bw.png -> .../gfx/ui/perks/ssu_dryad_summon_lindwurm_bw.png`
  - `gfx/ui/perks/perk_dryad_summon_snake.png -> .../gfx/ui/perks/ssu_dryad_summon_snake.png`
  - `gfx/ui/perks/perk_dryad_summon_snake_bw.png -> .../gfx/ui/perks/ssu_dryad_summon_snake_bw.png`
  - `gfx/ui/perks/perk_dryad_summon_unhold.png -> .../gfx/ui/perks/ssu_dryad_summon_unhold.png`
  - `gfx/ui/perks/perk_dryad_summon_unhold_bw.png -> .../gfx/ui/perks/ssu_dryad_summon_unhold_bw.png`
  - `gfx/ui/perks/perk_dryad_summon_wolf.png -> .../gfx/ui/perks/ssu_dryad_summon_wolf.png`
  - `gfx/ui/perks/perk_dryad_summon_wolf_bw.png -> .../gfx/ui/perks/ssu_dryad_summon_wolf_bw.png`
  - `gfx/ui/perks/perk_forest_blessing.png -> .../gfx/ui/perks/ssu_dryad_forest_blessing.png`
  - `gfx/ui/perks/perk_forest_blessing_bw.png -> .../gfx/ui/perks/ssu_dryad_forest_blessing_bw.png`
  - `gfx/ui/perks/perk_ghost_ghastly_touch.png -> .../gfx/ui/perks/ssu_necro_ghost_ghastly_touch.png`
  - `gfx/ui/perks/perk_ghost_ghastly_touch_sw.png -> .../gfx/ui/perks/ssu_necro_ghost_ghastly_touch_bw.png`
  - `gfx/ui/perks/perk_ghost_phase.png -> .../gfx/ui/perks/ssu_necro_ghost_phase.png`
  - `gfx/ui/perks/perk_ghost_phase_sw.png -> .../gfx/ui/perks/ssu_necro_ghost_phase_bw.png`
  - `gfx/ui/perks/perk_ghost_vanish.png -> .../gfx/ui/perks/ssu_necro_ghost_vanish.png`
  - `gfx/ui/perks/perk_ghost_vanish_sw.png -> .../gfx/ui/perks/ssu_necro_ghost_vanish_bw.png`
  - `gfx/ui/perks/perk_insect_breath.png -> .../gfx/ui/perks/ssu_necro_mummy_insect_breath.png`
  - `gfx/ui/perks/perk_insect_breath_sw.png -> .../gfx/ui/perks/ssu_necro_mummy_insect_breath_bw.png`
  - `gfx/ui/perks/perk_mummy_cursed_body.png -> .../gfx/ui/perks/ssu_necro_mummy_cursed_body.png`
  - `gfx/ui/perks/perk_mummy_cursed_body_sw.png -> .../gfx/ui/perks/ssu_necro_mummy_cursed_body_bw.png`
  - `gfx/ui/perks/perk_natural_regrowth.png -> .../gfx/ui/perks/ssu_dryad_natural_regrowth.png`
  - `gfx/ui/perks/perk_natural_regrowth_bw.png -> .../gfx/ui/perks/ssu_dryad_natural_regrowth_bw.png`
  - `gfx/ui/perks/perk_skeleton_harden_bone.png -> .../gfx/ui/perks/ssu_necro_skeleton_harden.png`
  - `gfx/ui/perks/perk_skeleton_harden_bone_sw.png -> .../gfx/ui/perks/ssu_necro_skeleton_harden_bw.png`
  - `gfx/ui/perks/perk_skeleton_reconstruction.png -> .../gfx/ui/perks/ssu_necro_skeleton_reconstruction.png`
  - `gfx/ui/perks/perk_skeleton_reconstruction_sw.png -> .../gfx/ui/perks/ssu_necro_skeleton_reconstruction_bw.png`
  - `gfx/ui/perks/perk_summon_skeleton.png -> .../gfx/ui/perks/ssu_necro_summon_skeleton.png`
  - `gfx/ui/perks/perk_summon_skeleton_sw.png -> .../gfx/ui/perks/ssu_necro_summon_skeleton_bw.png`
  - `gfx/ui/perks/perk_summon_zombie.png -> .../gfx/ui/perks/ssu_necro_summon_zombie.png`
  - `gfx/ui/perks/perk_summon_zombie_dog.png -> .../gfx/ui/perks/ssu_necro_summon_zombie_dog.png`
  - `gfx/ui/perks/perk_summon_zombie_dog_sw.png -> .../gfx/ui/perks/ssu_necro_summon_zombie_dog_bw.png`
  - `gfx/ui/perks/perk_summon_zombie_sw.png -> .../gfx/ui/perks/ssu_necro_summon_zombie_bw.png`
  - `gfx/ui/perks/perk_zombie_fallen_hero.png -> .../gfx/ui/perks/ssu_necro_zombie_fallen_hero.png`
  - `gfx/ui/perks/perk_zombie_fallen_hero_sw.png -> .../gfx/ui/perks/ssu_necro_zombie_fallen_hero_bw.png`
  - `gfx/ui/perks/perk_zombie_feasting_bite.png -> .../gfx/ui/perks/ssu_necro_zombie_feasting.png`
  - `gfx/ui/perks/perk_zombie_feasting_bite_sw.png -> .../gfx/ui/perks/ssu_necro_zombie_feasting_bw.png`
  - `gfx/ui/perks/perk_zombie_undying.png -> .../gfx/ui/perks/ssu_necro_zombie_undying.png`
  - `gfx/ui/perks/perk_zombie_undying_sw.png -> .../gfx/ui/perks/ssu_necro_zombie_undying_bw.png`
  - `gfx/skills/active_073.png -> .../gfx/skills/ssu_active_073.png`
  - `gfx/skills/active_073_sw.png -> .../gfx/skills/ssu_active_073_sw.png`
  - `gfx/skills/active_101.png -> .../gfx/skills/ssu_active_101.png`
  - `gfx/skills/active_213.png -> .../gfx/skills/ssu_active_213.png`
  - `gfx/skills/active_213_sw.png -> .../gfx/skills/ssu_active_213_sw.png`
  - `gfx/skills/active_22.png -> .../gfx/skills/ssu_active_22.png`
  - `gfx/skills/active_22_sw.png -> .../gfx/skills/ssu_active_22_sw.png`
  - `gfx/skills/active_41.png -> .../gfx/skills/ssu_active_41.png`
  - `gfx/skills/active_41_sw.png -> .../gfx/skills/ssu_active_41_sw.png`
  - `gfx/skills/active_42.png -> .../gfx/skills/ssu_active_42.png`
  - `gfx/skills/active_69.png -> .../gfx/skills/ssu_active_69.png`
  - `gfx/skills/active_69_sw.png -> .../gfx/skills/ssu_active_69_sw.png`
  - `gfx/skills/active_banner_wave.png -> .../gfx/skills/ssu_active_banner_wave.png`
  - `gfx/skills/active_banner_wave_bw.png -> .../gfx/skills/ssu_active_banner_wave_bw.png`
  - `gfx/skills/active_banshee.png -> .../gfx/skills/ssu_active_banshee.png`
  - `gfx/skills/active_banshee_sw.png -> .../gfx/skills/ssu_active_banshee_sw.png`
  - `gfx/skills/active_bunt.png -> .../gfx/skills/ssu_active_bunt.png`
  - `gfx/skills/active_bunt_sw.png -> .../gfx/skills/ssu_active_bunt_sw.png`
  - `gfx/skills/active_cr_03.png -> .../gfx/skills/ssu_active_03.png`
  - `gfx/skills/active_ghost_phase.png -> .../gfx/skills/ssu_active_ghost_phase.png`
  - `gfx/skills/active_ghost_phase_sw.png -> .../gfx/skills/ssu_active_ghost_phase_sw.png`
  - `gfx/skills/active_ghost_possess.png -> .../gfx/skills/ssu_active_ghost_possess.png`
  - `gfx/skills/active_ghost_possess_sw.png -> .../gfx/skills/ssu_active_ghost_possess_sw.png`
  - `gfx/skills/active_summon_skeleton.png -> .../gfx/skills/ssu_active_summon_skeleton.png`
  - `gfx/skills/active_summon_skeleton_sw.png -> .../gfx/skills/ssu_active_summon_skeleton_sw.png`
  - `gfx/skills/active_summon_zombie.png -> .../gfx/skills/ssu_active_summon_zombie.png`
  - `gfx/skills/active_summon_zombie_dog.png -> .../gfx/skills/ssu_active_summon_zombie_dog.png`
  - `gfx/skills/active_summon_zombie_dog_sw.png -> .../gfx/skills/ssu_active_summon_zombie_dog_sw.png`
  - `gfx/skills/active_summon_zombie_sw.png -> .../gfx/skills/ssu_active_summon_zombie_sw.png`
  - `gfx/skills/changji_01.png -> .../gfx/skills/ssu_spontoon_01_thrust.png`
  - `gfx/skills/changji_01_sw.png -> .../gfx/skills/ssu_spontoon_01_thrust_sw.png`
  - `gfx/skills/crClarity_skill.png -> .../gfx/skills/ssu_clarity_skill.png`
  - `gfx/skills/crClarity_skill_bw.png -> .../gfx/skills/ssu_clarity_skill_bw.png`
  - `gfx/skills/cr_charge.png -> .../gfx/skills/ssu_charge.png`
  - `gfx/skills/cr_charge_sw.png -> .../gfx/skills/ssu_charge_sw.png`
  - `gfx/skills/crrapidmarch_skill.png -> .../gfx/skills/ssu_rapidmarch_skill.png`
  - `gfx/skills/crrapidmarch_skill_bw.png -> .../gfx/skills/ssu_rapidmarch_skill_bw.png`
  - `gfx/skills/dryad_forest_blessing.png -> .../gfx/skills/ssu_dryad_forest_blessing.png`
  - `gfx/skills/dryad_forest_blessing_sw.png -> .../gfx/skills/ssu_dryad_forest_blessing_sw.png`
  - `gfx/skills/dryad_natural_regrowth.png -> .../gfx/skills/ssu_dryad_natural_regrowth.png`
  - `gfx/skills/dryad_natural_regrowth_sw.png -> .../gfx/skills/ssu_dryad_natural_regrowth_sw.png`
  - `gfx/skills/dryad_summon_lindy.png -> .../gfx/skills/ssu_dryad_summon_lindy.png`
  - `gfx/skills/dryad_summon_lindy_sw.png -> .../gfx/skills/ssu_dryad_summon_lindy_sw.png`
  - `gfx/skills/dryad_summon_snake.png -> .../gfx/skills/ssu_dryad_summon_snake.png`
  - `gfx/skills/dryad_summon_snake_sw.png -> .../gfx/skills/ssu_dryad_summon_snake_sw.png`
  - `gfx/skills/dryad_summon_unhold.png -> .../gfx/skills/ssu_dryad_summon_unhold.png`
  - `gfx/skills/dryad_summon_unhold_sw.png -> .../gfx/skills/ssu_dryad_summon_unhold_sw.png`
  - `gfx/skills/dryad_summon_wolf.png -> .../gfx/skills/ssu_dryad_summon_wolf.png`
  - `gfx/skills/dryad_summon_wolf_sw.png -> .../gfx/skills/ssu_dryad_summon_wolf_sw.png`
  - `gfx/skills/earth_hammer_smite.png -> .../gfx/skills/ssu_earth_hammer_smite.png`
  - `gfx/skills/earth_hammer_smite_bw.png -> .../gfx/skills/ssu_earth_hammer_smite_bw.png`
  - `gfx/skills/jinweapon02_01.png -> .../gfx/skills/ssu_named_spontoon_thrust.png`
  - `gfx/skills/jinweapon02_01_sw.png -> .../gfx/skills/ssu_named_spontoon_thrust_sw.png`
  - `gfx/skills/jinweapon02_02.png -> .../gfx/skills/ssu_named_spontoon_strike.png`
  - `gfx/skills/jinweapon02_02_sw.png -> .../gfx/skills/ssu_named_spontoon_strike_sw.png`
  - `gfx/skills/jinweapon12_01.png -> .../gfx/skills/ssu_spontoon_03_thrust.png`
  - `gfx/skills/jinweapon12_01_sw.png -> .../gfx/skills/ssu_spontoon_03_thrust_sw.png`
  - `gfx/skills/jinweapon12_02.png -> .../gfx/skills/ssu_spontoon_strike.png`
  - `gfx/skills/jinweapon12_02_sw.png -> .../gfx/skills/ssu_spontoon_strike_sw.png`
  - `gfx/skills/jinweapon18_01.png -> .../gfx/skills/ssu_spontoon_02_thrust.png`
  - `gfx/skills/jinweapon18_01_sw.png -> .../gfx/skills/ssu_spontoon_02_thrust_sw.png`
  - `gfx/skills/jinweapon18_02.png -> .../gfx/skills/ssu_spontoon_02_strike.png`
  - `gfx/skills/jinweapon18_02_sw.png -> .../gfx/skills/ssu_spontoon_02_strike_sw.png`
  - `gfx/skills/jinweapon19_01.png -> .../gfx/skills/ssu_named_spontoon_jab.png`
  - `gfx/skills/jinweapon19_01_sw.png -> .../gfx/skills/ssu_named_spontoon_jab_sw.png`
  - `gfx/skills/jinweapon19_02.png -> .../gfx/skills/ssu_spontoon_jab.png`
  - `gfx/skills/jinweapon19_02_sw.png -> .../gfx/skills/ssu_spontoon_jab_sw.png`
  - `gfx/skills/phantom_strike_effect.png -> .../gfx/skills/ssu_phantom_strike_effect.png`
  - `gfx/skills/ptr_armor_fatigue_recovery_effect.png -> .../gfx/skills/ssu_ptr_armor_fatigue_recovery_effect.png`
  - `gfx/skills/skull_spawn_effect.png -> .../gfx/skills/ssu_skull_spawn_effect.png`
  - `gfx/ui/backgrounds/background_ancient_auxiliary.png -> .../gfx/ui/backgrounds/ssu_background_ancient_auxiliary.png`
  - `gfx/ui/backgrounds/background_ancient_honour_guard.png -> .../gfx/ui/backgrounds/ssu_background_ancient_honour_guard.png`
  - `gfx/ui/backgrounds/background_ancient_legionary.png -> .../gfx/ui/backgrounds/ssu_background_ancient_legionary.png`
  - `gfx/ui/backgrounds/background_banshee.png -> .../gfx/ui/backgrounds/ssu_background_banshee.png`
  - `gfx/ui/backgrounds/background_embalmbed_priest.png -> .../gfx/ui/backgrounds/ssu_background_embalmbed_priest.png`
  - `gfx/ui/backgrounds/background_embalmbed_slave.png -> .../gfx/ui/backgrounds/ssu_background_embalmbed_slave.png`
  - `gfx/ui/backgrounds/background_embalmbed_soldier.png -> .../gfx/ui/backgrounds/ssu_background_embalmbed_soldier.png`
  - `gfx/ui/backgrounds/background_fallen_hero.png -> .../gfx/ui/backgrounds/ssu_background_fallen_hero.png`
  - `gfx/ui/backgrounds/background_ghost.png -> .../gfx/ui/backgrounds/ssu_background_ghost.png`
  - `gfx/ui/backgrounds/background_lorekeeper.png -> .../gfx/ui/backgrounds/ssu_necro_background_lorekeeper.png`
  - `gfx/ui/backgrounds/background_skeledog.png -> .../gfx/ui/backgrounds/ssu_background_skeledog.png`
  - `gfx/ui/backgrounds/background_vampire.png -> .../gfx/ui/backgrounds/ssu_background_vampire.png`
  - `gfx/ui/backgrounds/dryad_archer_background.png -> .../gfx/ui/backgrounds/ssu_dryad_archer_background.png`
  - `gfx/ui/backgrounds/dryad_avatar_background.png -> .../gfx/ui/backgrounds/ssu_dryad_avatar_background.png`
  - `gfx/ui/backgrounds/dryad_background.png -> .../gfx/ui/backgrounds/ssu_dryad_background.png`
  - `gfx/ui/backgrounds/dryad_shaman_background.png -> .../gfx/ui/backgrounds/ssu_dryad_shaman_background.png`
  - `gfx/ui/backgrounds/dryad_tamer_background.png -> .../gfx/ui/backgrounds/ssu_dryad_tamer_background.png`
  - `gfx/ui/backgrounds/dryad_warrior_background.png -> .../gfx/ui/backgrounds/ssu_dryad_warrior_background.png`
  - `gfx/ui/backgrounds/veteran_sellsword_background.png -> .../gfx/ui/backgrounds/ssu_veteran_sellsword_background.png`
  - `gfx/ui/icons/legendary_weapon.png -> .../gfx/ui/icons/ssu_legendary_weapon.png`
  - `gfx/ui/injury/injury_permanent_icon_headless.png -> .../gfx/ui/injury/ssu_injury_permanent_icon_headless.png`
  - `gfx/ui/items/accessory/militia_armband.png -> .../gfx/ui/items/accessory/ssu_militia_armband.png`
  - `gfx/ui/items/ammo/forest_heart_ammo.png -> .../gfx/ui/items/ammo/ssu_forest_heart_ammo.png`
  - `gfx/ui/items/ammo/forest_heart_empty.png -> .../gfx/ui/items/ammo/ssu_forest_heart_empty.png`
  - `gfx/ui/items/ammo/quiver_bleed.png -> .../gfx/ui/items/ammo/ssu_quiver_bleed.png`
  - `gfx/ui/items/ammo/quiver_bleed_empty.png -> .../gfx/ui/items/ammo/ssu_quiver_bleed_empty.png`
  - `gfx/ui/items/ammo/quiver_bleedbolts.png -> .../gfx/ui/items/ammo/ssu_quiver_bleedbolts.png`
  - `gfx/ui/items/ammo/quiver_bleedbolts_empty.png -> .../gfx/ui/items/ammo/ssu_quiver_bleedbolts_empty.png`
  - `gfx/ui/items/ammo/quiver_fire.png -> .../gfx/ui/items/ammo/ssu_quiver_fire.png`
  - `gfx/ui/items/ammo/quiver_fire_empty.png -> .../gfx/ui/items/ammo/ssu_quiver_fire_empty.png`
  - `gfx/ui/items/ammo/quiver_firebolts.png -> .../gfx/ui/items/ammo/ssu_quiver_firebolts.png`
  - `gfx/ui/items/ammo/quiver_firebolts_empty.png -> .../gfx/ui/items/ammo/ssu_quiver_firebolts_empty.png`
  - `gfx/ui/items/ammo/quiver_ice.png -> .../gfx/ui/items/ammo/ssu_quiver_ice.png`
  - `gfx/ui/items/ammo/quiver_ice_empty.png -> .../gfx/ui/items/ammo/ssu_quiver_ice_empty.png`
  - `gfx/ui/items/ammo/quiver_icebolts.png -> .../gfx/ui/items/ammo/ssu_quiver_icebolts.png`
  - `gfx/ui/items/ammo/quiver_icebolts_empty.png -> .../gfx/ui/items/ammo/ssu_quiver_icebolts_empty.png`
  - `gfx/ui/items/ammo/quiver_phantom.png -> .../gfx/ui/items/ammo/ssu_quiver_phantom.png`
  - `gfx/ui/items/ammo/quiver_phantom_empty.png -> .../gfx/ui/items/ammo/ssu_quiver_phantom_empty.png`
  - `gfx/ui/items/ammo/quiver_phantombolts.png -> .../gfx/ui/items/ammo/ssu_quiver_phantombolts.png`
  - `gfx/ui/items/ammo/quiver_phantombolts_empty.png -> .../gfx/ui/items/ammo/ssu_quiver_phantombolts_empty.png`
  - `gfx/ui/items/ammo/quiver_poison.png -> .../gfx/ui/items/ammo/ssu_quiver_poison.png`
  - `gfx/ui/items/ammo/quiver_poison_empty.png -> .../gfx/ui/items/ammo/ssu_quiver_poison_empty.png`
  - `gfx/ui/items/ammo/quiver_poisonbolts.png -> .../gfx/ui/items/ammo/ssu_quiver_poisonbolts.png`
  - `gfx/ui/items/ammo/quiver_poisonbolts_empty.png -> .../gfx/ui/items/ammo/ssu_quiver_poisonbolts_empty.png`
  - `gfx/ui/items/consumables/potion_demon.png -> .../gfx/ui/items/consumables/ssu_potion_demon.png`
  - `gfx/ui/items/consumables/potion_greenwood.png -> .../gfx/ui/items/consumables/ssu_potion_greenwood.png`
  - `gfx/ui/items/consumables/potion_redback.png -> .../gfx/ui/items/consumables/ssu_potion_redback.png`
  - `gfx/ui/items/consumables/potion_rock.png -> .../gfx/ui/items/consumables/ssu_potion_rock.png`
  - `gfx/ui/items/consumables/potion_skin.png -> .../gfx/ui/items/consumables/ssu_potion_skin.png`
  - `gfx/ui/items/consumables/potion_stoll.png -> .../gfx/ui/items/consumables/ssu_potion_stoll.png`
  - `gfx/ui/items/consumables/potion_white_direwolf.png -> .../gfx/ui/items/consumables/ssu_potion_white_direwolf.png`
  - `gfx/ui/items/consumables/vial_red_01.png -> .../gfx/ui/items/consumables/ssu_vial_red_01.png`
  - `gfx/ui/items/helmets/inventory_helmet_cr204.png -> .../gfx/ui/items/helmets/ssu_inventory_helmet_204.png`
  - `gfx/ui/items/helmets/inventory_helmet_cr206.png -> .../gfx/ui/items/helmets/ssu_inventory_helmet_206.png`
  - `gfx/ui/items/helmets/inventory_helmet_cr238.png -> .../gfx/ui/items/helmets/ssu_inventory_helmet_238.png`
  - `gfx/ui/items/helmets/inventory_helmet_cr239.png -> .../gfx/ui/items/helmets/ssu_inventory_helmet_239.png`
  - `gfx/ui/items/helmets/inventory_helmet_cr2391.png -> .../gfx/ui/items/helmets/ssu_inventory_helmet_2391.png`
  - `gfx/ui/items/helmets/inventory_helmet_cr61.png -> .../gfx/ui/items/helmets/ssu_inventory_helmet_61.png`
  - `gfx/ui/items/helmets/inventory_helmet_cr62.png -> .../gfx/ui/items/helmets/ssu_inventory_helmet_62.png`
  - `gfx/ui/items/helmets/inventory_helmet_cr63.png -> .../gfx/ui/items/helmets/ssu_inventory_helmet_63.png`
  - `gfx/ui/items/helmets/inventory_helmet_cr71.png -> .../gfx/ui/items/helmets/ssu_inventory_helmet_71.png`
  - `gfx/ui/items/helmets/inventory_helmet_cr72.png -> .../gfx/ui/items/helmets/ssu_inventory_helmet_72.png`
  - `gfx/ui/items/helmets/inventory_helmet_cr73.png -> .../gfx/ui/items/helmets/ssu_inventory_helmet_73.png`
  - `gfx/ui/items/helmets/inventory_helmet_cr74.png -> .../gfx/ui/items/helmets/ssu_inventory_helmet_74.png`
  - `gfx/ui/items/helmets/inventory_legend_helmet_barbarian_berserker_01.png -> .../gfx/ui/items/helmets/ssu_inventory_legend_helmet_barbarian_berserker_01.png`
  - `gfx/ui/items/legend_armor/icon_ancient_lich_attire.png -> .../gfx/ui/items/legend_armor/ssu_icon_ancient_lich_attire.png`
  - `gfx/ui/items/legend_armor/icon_cr_adorned_heavy_plate_00.png -> .../gfx/ui/items/legend_armor/ssu_icon_adorned_heavy_plate_00.png`
  - `gfx/ui/items/legend_armor/icon_cr_adorned_mail_shirt_00.png -> .../gfx/ui/items/legend_armor/ssu_icon_adorned_mail_shirt_00.png`
  - `gfx/ui/items/legend_armor/icon_cr_adorned_warriors_plate_00.png -> .../gfx/ui/items/legend_armor/ssu_icon_adorned_warriors_plate_00.png`
  - `gfx/ui/items/legend_armor/icon_cr_armor_hauberk_sleevless_named_00.png -> .../gfx/ui/items/legend_armor/ssu_icon_armor_hauberk_sleevless_named_00.png`
  - `gfx/ui/items/legend_armor/icon_cr_emperors_armor_00.png -> .../gfx/ui/items/legend_armor/ssu_icon_emperors_armor_00.png`
  - `gfx/ui/items/legend_armor/icon_cr_emperors_armor_01.png -> .../gfx/ui/items/legend_armor/ssu_icon_emperors_armor_01.png`
  - `gfx/ui/items/legend_armor/icon_cr_leather_lamellar_harness_heavy_rotten_00.png -> .../gfx/ui/items/legend_armor/ssu_icon_leather_lamellar_harness_heavy_rotten_00.png`
  - `gfx/ui/items/legend_armor/icon_cr_leather_lamellar_heavy_rotten_00.png -> .../gfx/ui/items/legend_armor/ssu_icon_leather_lamellar_heavy_rotten_00.png`
  - `gfx/ui/items/legend_armor/icon_cr_named_heraldic_mail.png -> .../gfx/ui/items/legend_armor/ssu_icon_named_heraldic_mail.png`
  - `gfx/ui/items/legend_armor/icon_cr_named_noble_mail_armor.png -> .../gfx/ui/items/legend_armor/ssu_icon_named_noble_mail_armor.png`
  - `gfx/ui/items/legend_armor/icon_cr_named_plated_mail_hauberk.png -> .../gfx/ui/items/legend_armor/ssu_icon_named_plated_mail_hauberk.png`
  - `gfx/ui/items/legend_armor/icon_cr_named_sellswords_armor.png -> .../gfx/ui/items/legend_armor/ssu_icon_named_sellswords_armor.png`
  - `gfx/ui/items/legend_armor/icon_dryad_chain_00.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_chain_00.png`
  - `gfx/ui/items/legend_armor/icon_dryad_chain_01.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_chain_01.png`
  - `gfx/ui/items/legend_armor/icon_dryad_chain_02.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_chain_02.png`
  - `gfx/ui/items/legend_armor/icon_dryad_chain_03.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_chain_03.png`
  - `gfx/ui/items/legend_armor/icon_dryad_chain_04.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_chain_04.png`
  - `gfx/ui/items/legend_armor/icon_dryad_cloak_00.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_cloak_00.png`
  - `gfx/ui/items/legend_armor/icon_dryad_cloak_01.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_cloak_01.png`
  - `gfx/ui/items/legend_armor/icon_dryad_cloak_02.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_cloak_02.png`
  - `gfx/ui/items/legend_armor/icon_dryad_cloak_03.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_cloak_03.png`
  - `gfx/ui/items/legend_armor/icon_dryad_cloak_04.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_cloak_04.png`
  - `gfx/ui/items/legend_armor/icon_dryad_cloth_00.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_cloth_00.png`
  - `gfx/ui/items/legend_armor/icon_dryad_pauldrons_00.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_pauldrons_00.png`
  - `gfx/ui/items/legend_armor/icon_dryad_pauldrons_01.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_pauldrons_01.png`
  - `gfx/ui/items/legend_armor/icon_dryad_pauldrons_02.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_pauldrons_02.png`
  - `gfx/ui/items/legend_armor/icon_dryad_pauldrons_03.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_pauldrons_03.png`
  - `gfx/ui/items/legend_armor/icon_dryad_pauldrons_04.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_pauldrons_04.png`
  - `gfx/ui/items/legend_armor/icon_dryad_plate_00.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_plate_00.png`
  - `gfx/ui/items/legend_armor/icon_dryad_plate_01.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_plate_01.png`
  - `gfx/ui/items/legend_armor/icon_dryad_plate_02.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_plate_02.png`
  - `gfx/ui/items/legend_armor/icon_dryad_plate_03.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_plate_03.png`
  - `gfx/ui/items/legend_armor/icon_dryad_plate_04.png -> .../gfx/ui/items/legend_armor/ssu_dryad_icon_plate_04.png`
  - `gfx/ui/items/legend_armor/icon_lindwurm_armor_00.png -> .../gfx/ui/items/legend_armor/ssu_icon_lindwurm_armor_00.png`
  - `gfx/ui/items/legend_armor/icon_lindwurm_armor_01.png -> .../gfx/ui/items/legend_armor/ssu_icon_lindwurm_armor_01.png`
  - `gfx/ui/items/legend_armor/icon_necro_embalmbed_priest_body.png -> .../gfx/ui/items/legend_armor/ssu_necro_icon_embalmbed_priest_body.png`
  - `gfx/ui/items/legend_armor/icon_necro_embalmbed_soldier_body.png -> .../gfx/ui/items/legend_armor/ssu_necro_icon_embalmbed_soldier_body.png`
  - `gfx/ui/items/legend_armor/inventory_ancient_lich_attire.png -> .../gfx/ui/items/legend_armor/ssu_inventory_ancient_lich_attire.png`
  - `gfx/ui/items/legend_armor/inventory_cr_adorned_heavy_plate_00.png -> .../gfx/ui/items/legend_armor/ssu_inventory_adorned_heavy_plate_00.png`
  - `gfx/ui/items/legend_armor/inventory_cr_adorned_mail_shirt_00.png -> .../gfx/ui/items/legend_armor/ssu_inventory_adorned_mail_shirt_00.png`
  - `gfx/ui/items/legend_armor/inventory_cr_adorned_warriors_plate_00.png -> .../gfx/ui/items/legend_armor/ssu_inventory_adorned_warriors_plate_00.png`
  - `gfx/ui/items/legend_armor/inventory_cr_armor_hauberk_sleevless_named_00.png -> .../gfx/ui/items/legend_armor/ssu_inventory_armor_hauberk_sleevless_named_00.png`
  - `gfx/ui/items/legend_armor/inventory_cr_emperors_armor_00.png -> .../gfx/ui/items/legend_armor/ssu_inventory_emperors_armor_00.png`
  - `gfx/ui/items/legend_armor/inventory_cr_emperors_armor_01.png -> .../gfx/ui/items/legend_armor/ssu_inventory_emperors_armor_01.png`
  - `gfx/ui/items/legend_armor/inventory_cr_leather_lamellar_harness_heavy_rotten_00.png -> .../gfx/ui/items/legend_armor/ssu_inventory_leather_lamellar_harness_heavy_rotten_00.png`
  - `gfx/ui/items/legend_armor/inventory_cr_leather_lamellar_heavy_rotten_00.png -> .../gfx/ui/items/legend_armor/ssu_inventory_leather_lamellar_heavy_rotten_00.png`
  - `gfx/ui/items/legend_armor/inventory_cr_named_heraldic_mail.png -> .../gfx/ui/items/legend_armor/ssu_inventory_named_heraldic_mail.png`
  - `gfx/ui/items/legend_armor/inventory_cr_named_noble_mail_armor.png -> .../gfx/ui/items/legend_armor/ssu_inventory_named_noble_mail_armor.png`
  - `gfx/ui/items/legend_armor/inventory_cr_named_plated_mail_hauberk.png -> .../gfx/ui/items/legend_armor/ssu_inventory_named_plated_mail_hauberk.png`
  - `gfx/ui/items/legend_armor/inventory_cr_named_sellswords_armor.png -> .../gfx/ui/items/legend_armor/ssu_inventory_named_sellswords_armor.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_chain_00.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_chain_00.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_chain_01.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_chain_01.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_chain_02.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_chain_02.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_chain_03.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_chain_03.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_chain_04.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_chain_04.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_cloak_00.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_cloak_00.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_cloak_01.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_cloak_01.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_cloak_02.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_cloak_02.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_cloak_03.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_cloak_03.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_cloak_04.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_cloak_04.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_cloth_00.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_cloth_00.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_pauldrons_00.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_pauldrons_00.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_pauldrons_01.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_pauldrons_01.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_pauldrons_02.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_pauldrons_02.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_pauldrons_03.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_pauldrons_03.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_pauldrons_04.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_pauldrons_04.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_plate_00.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_plate_00.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_plate_01.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_plate_01.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_plate_02.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_plate_02.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_plate_03.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_plate_03.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_plate_04.png -> .../gfx/ui/items/legend_armor/ssu_dryad_inventory_plate_04.png`
  - `gfx/ui/items/legend_armor/inventory_lindwurm_armor_00.png -> .../gfx/ui/items/legend_armor/ssu_inventory_lindwurm_armor_00.png`
  - `gfx/ui/items/legend_armor/inventory_lindwurm_armor_01.png -> .../gfx/ui/items/legend_armor/ssu_inventory_lindwurm_armor_01.png`
  - `gfx/ui/items/legend_armor/inventory_necro_embalmbed_priest_body.png -> .../gfx/ui/items/legend_armor/ssu_necro_inventory_embalmbed_priest_body.png`
  - `gfx/ui/items/legend_armor/inventory_necro_embalmbed_soldier_body.png -> .../gfx/ui/items/legend_armor/ssu_necro_inventory_embalmbed_soldier_body.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_helmet_00.png -> .../gfx/ui/items/legend_helmets/ssu_dryad_icon_helmet_00.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_helmet_01.png -> .../gfx/ui/items/legend_helmets/ssu_dryad_icon_helmet_01.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_helmet_02.png -> .../gfx/ui/items/legend_helmets/ssu_dryad_icon_helmet_02.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_helmet_03.png -> .../gfx/ui/items/legend_helmets/ssu_dryad_icon_helmet_03.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_helmet_04.png -> .../gfx/ui/items/legend_helmets/ssu_dryad_icon_helmet_04.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_helmet_05.png -> .../gfx/ui/items/legend_helmets/ssu_dryad_icon_helmet_05.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_horns_00.png -> .../gfx/ui/items/legend_helmets/ssu_dryad_icon_horns_00.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_horns_01.png -> .../gfx/ui/items/legend_helmets/ssu_dryad_icon_horns_01.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_horns_02.png -> .../gfx/ui/items/legend_helmets/ssu_dryad_icon_horns_02.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_horns_03.png -> .../gfx/ui/items/legend_helmets/ssu_dryad_icon_horns_03.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_horns_04.png -> .../gfx/ui/items/legend_helmets/ssu_dryad_icon_horns_04.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_horns_05.png -> .../gfx/ui/items/legend_helmets/ssu_dryad_icon_horns_05.png`
  - `gfx/ui/items/legend_helmets/icon_knightly_fullhelm_00.png -> .../gfx/ui/items/legend_helmets/ssu_icon_knightly_fullhelm_00.png`
  - `gfx/ui/items/legend_helmets/icon_lindwurm_helmet_00.png -> .../gfx/ui/items/legend_helmets/ssu_icon_lindwurm_helmet_00.png`
  - `gfx/ui/items/legend_helmets/icon_lindwurm_helmet_01.png -> .../gfx/ui/items/legend_helmets/ssu_icon_lindwurm_helmet_01.png`
  - `gfx/ui/items/legend_helmets/icon_mountain_helmet_00.png -> .../gfx/ui/items/legend_helmets/ssu_icon_mountain_helmet_00.png`
  - `gfx/ui/items/legend_helmets/icon_mountain_helmet_01.png -> .../gfx/ui/items/legend_helmets/ssu_icon_mountain_helmet_01.png`
  - `gfx/ui/items/legend_helmets/inventory_ancient_lich_headpiece.png -> .../gfx/ui/items/legend_helmets/ssu_inventory_ancient_lich_headpiece.png`
  - `gfx/ui/items/legend_helmets/inventory_hyena_helm_01.png -> .../gfx/ui/items/legend_helmets/ssu_inventory_hyena_helm_01.png`
  - `gfx/ui/items/supplies/necro_dog.png -> .../gfx/ui/items/supplies/ssu_necro_dog.png`
  - `gfx/ui/items/tools/acid_flask_02.png -> .../gfx/ui/items/tools/ssu_acid_flask_02.png`
  - `gfx/ui/items/tools/acid_flask_02_70x70.png -> .../gfx/ui/items/tools/ssu_acid_flask_02_70x70.png`
  - `gfx/ui/items/tools/ancient_lich_book.png -> .../gfx/ui/items/tools/ssu_ancient_lich_book.png`
  - `gfx/ui/items/tools/ancient_lich_book_70x70.png -> .../gfx/ui/items/tools/ssu_ancient_lich_book_70x70.png`
  - `gfx/ui/items/weapons/melee/bone_staff_70x140.png -> .../gfx/ui/items/weapons/melee/ssu_bone_staff_70x140.png`
  - `gfx/ui/items/weapons/melee/bone_staff_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_bone_staff_70x70.png`
  - `gfx/ui/items/weapons/melee/cr_fan_axe_01.png -> .../gfx/ui/items/weapons/melee/ssu_fan_axe_01.png`
  - `gfx/ui/items/weapons/melee/cr_fan_axe_01_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_fan_axe_01_70x70.png`
  - `gfx/ui/items/weapons/melee/cr_kreigsmesser.png -> .../gfx/ui/items/weapons/melee/ssu_kreigsmesser.png`
  - `gfx/ui/items/weapons/melee/cr_kreigsmesser_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_kreigsmesser_70x70.png`
  - `gfx/ui/items/weapons/melee/cr_orc_sword.png -> .../gfx/ui/items/weapons/melee/ssu_orc_sword.png`
  - `gfx/ui/items/weapons/melee/cr_orc_sword_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_orc_sword_70x70.png`
  - `gfx/ui/items/weapons/melee/cr_spontoon_01.png -> .../gfx/ui/items/weapons/melee/ssu_spontoon_01.png`
  - `gfx/ui/items/weapons/melee/cr_spontoon_01_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_spontoon_01_70x70.png`
  - `gfx/ui/items/weapons/melee/cr_spontoon_02.png -> .../gfx/ui/items/weapons/melee/ssu_spontoon_02.png`
  - `gfx/ui/items/weapons/melee/cr_spontoon_02_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_spontoon_02_70x70.png`
  - `gfx/ui/items/weapons/melee/cr_spontoon_03.png -> .../gfx/ui/items/weapons/melee/ssu_spontoon_03.png`
  - `gfx/ui/items/weapons/melee/cr_spontoon_03_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_spontoon_03_70x70.png`
  - `gfx/ui/items/weapons/melee/cr_staff_01.png -> .../gfx/ui/items/weapons/melee/ssu_staff_01.png`
  - `gfx/ui/items/weapons/melee/cr_staff_01_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_staff_01_70x70.png`
  - `gfx/ui/items/weapons/melee/crdouboeaxe_01.png -> .../gfx/ui/items/weapons/melee/ssu_double_axe_01.png`
  - `gfx/ui/items/weapons/melee/crdouboeaxe_01_70.png -> .../gfx/ui/items/weapons/melee/ssu_double_axe_01_70.png`
  - `gfx/ui/items/weapons/melee/crdouboecleaver_01.png -> .../gfx/ui/items/weapons/melee/ssu_double_cleaver_01.png`
  - `gfx/ui/items/weapons/melee/crdouboecleaver_01_70.png -> .../gfx/ui/items/weapons/melee/ssu_double_cleaver_01_70.png`
  - `gfx/ui/items/weapons/melee/crgoedendag_03.png -> .../gfx/ui/items/weapons/melee/ssu_goedendag_03.png`
  - `gfx/ui/items/weapons/melee/crgoedendag_03_70.png -> .../gfx/ui/items/weapons/melee/ssu_goedendag_03_70.png`
  - `gfx/ui/items/weapons/melee/dryad_cleaver.png -> .../gfx/ui/items/weapons/melee/ssu_dryad_cleaver.png`
  - `gfx/ui/items/weapons/melee/dryad_cleaver_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_dryad_cleaver_70x70.png`
  - `gfx/ui/items/weapons/melee/dryad_flail.png -> .../gfx/ui/items/weapons/melee/ssu_dryad_flail.png`
  - `gfx/ui/items/weapons/melee/dryad_flail_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_dryad_flail_70x70.png`
  - `gfx/ui/items/weapons/melee/dryad_spear.png -> .../gfx/ui/items/weapons/melee/ssu_dryad_spear.png`
  - `gfx/ui/items/weapons/melee/dryad_spear_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_dryad_spear_70x70.png`
  - `gfx/ui/items/weapons/melee/dryad_staff.png -> .../gfx/ui/items/weapons/melee/ssu_dryad_staff.png`
  - `gfx/ui/items/weapons/melee/dryad_staff_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_dryad_staff_70x70.png`
  - `gfx/ui/items/weapons/melee/kuangzhanshishuangfu.png -> .../gfx/ui/items/weapons/melee/ssu_berserker_twinaxes.png`
  - `gfx/ui/items/weapons/melee/kuangzhanshishuangfu02.png -> .../gfx/ui/items/weapons/melee/ssu_berserker_twinaxes_02.png`
  - `gfx/ui/items/weapons/melee/kuangzhanshishuangfu02_70.png -> .../gfx/ui/items/weapons/melee/ssu_berserker_twinaxes_02_70.png`
  - `gfx/ui/items/weapons/melee/kuangzhanshishuangfu03.png -> .../gfx/ui/items/weapons/melee/ssu_berserker_twinaxes_03.png`
  - `gfx/ui/items/weapons/melee/kuangzhanshishuangfu03_70.png -> .../gfx/ui/items/weapons/melee/ssu_berserker_twinaxes_03_70.png`
  - `gfx/ui/items/weapons/melee/kuangzhanshishuangfu_70.png -> .../gfx/ui/items/weapons/melee/ssu_berserker_twinaxes_70.png`
  - `gfx/ui/items/weapons/melee/kuangzhanshishuangkandao.png -> .../gfx/ui/items/weapons/melee/ssu_berserker_twincleavers.png`
  - `gfx/ui/items/weapons/melee/kuangzhanshishuangkandao02.png -> .../gfx/ui/items/weapons/melee/ssu_berserker_twincleavers_02.png`
  - `gfx/ui/items/weapons/melee/kuangzhanshishuangkandao02_70.png -> .../gfx/ui/items/weapons/melee/ssu_berserker_twincleavers_02_70.png`
  - `gfx/ui/items/weapons/melee/kuangzhanshishuangkandao_70.png -> .../gfx/ui/items/weapons/melee/ssu_berserker_twincleavers_70.png`
  - `gfx/ui/items/weapons/melee/legend_flail_ranged_03.png -> .../gfx/ui/items/weapons/melee/ssu_legend_flail_ranged_03.png`
  - `gfx/ui/items/weapons/melee/legend_flail_ranged_03_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_legend_flail_ranged_03_70x70.png`
  - `gfx/ui/items/weapons/melee/legend_katar_02.png -> .../gfx/ui/items/weapons/melee/ssu_legend_katar_02.png`
  - `gfx/ui/items/weapons/melee/legend_katar_02_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_legend_katar_02_70x70.png`
  - `gfx/ui/items/weapons/melee/longaxe_03.png -> .../gfx/ui/items/weapons/melee/ssu_longaxe_03.png`
  - `gfx/ui/items/weapons/melee/longaxe_03_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_longaxe_03_70x70.png`
  - `gfx/ui/items/weapons/melee/named_orc_1h_sword.png -> .../gfx/ui/items/weapons/melee/ssu_named_orc_1h_sword.png`
  - `gfx/ui/items/weapons/melee/named_orc_1h_sword_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_named_orc_1h_sword_70x70.png`
  - `gfx/ui/items/weapons/melee/named_orc_cleaver_2h.png -> .../gfx/ui/items/weapons/melee/ssu_named_orc_cleaver_2h.png`
  - `gfx/ui/items/weapons/melee/named_orc_cleaver_2h_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_named_orc_cleaver_2h_70x70.png`
  - `gfx/ui/items/weapons/melee/named_orc_hammer_2h.png -> .../gfx/ui/items/weapons/melee/ssu_named_orc_hammer_2h.png`
  - `gfx/ui/items/weapons/melee/named_orc_hammer_2h_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_named_orc_hammer_2h_70x70.png`
  - `gfx/ui/items/weapons/melee/named_spontoon_01.png -> .../gfx/ui/items/weapons/melee/ssu_named_spontoon_01.png`
  - `gfx/ui/items/weapons/melee/named_spontoon_01_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_named_spontoon_01_70x70.png`
  - `gfx/ui/items/weapons/melee/named_spontoon_02.png -> .../gfx/ui/items/weapons/melee/ssu_named_spontoon_02.png`
  - `gfx/ui/items/weapons/melee/named_spontoon_02_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_named_spontoon_02_70x70.png`
  - `gfx/ui/items/weapons/melee/orc_axe_named_04.png -> .../gfx/ui/items/weapons/melee/ssu_orc_axe_named_04.png`
  - `gfx/ui/items/weapons/melee/orc_axe_named_04_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_orc_axe_named_04_70x70.png`
  - `gfx/ui/items/weapons/melee/orc_hammer_2h_low.png -> .../gfx/ui/items/weapons/melee/ssu_orc_hammer_2h_low.png`
  - `gfx/ui/items/weapons/melee/orc_hammer_2h_low_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_orc_hammer_2h_low_70x70.png`
  - `gfx/ui/items/weapons/melee/orc_mace.png -> .../gfx/ui/items/weapons/melee/ssu_orc_mace.png`
  - `gfx/ui/items/weapons/melee/orc_mace_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_orc_mace_70x70.png`
  - `gfx/ui/items/weapons/melee/orc_named_mace_2h.png -> .../gfx/ui/items/weapons/melee/ssu_orc_named_mace_2h.png`
  - `gfx/ui/items/weapons/melee/orc_named_mace_2h_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_orc_named_mace_2h_70x70.png`
  - `gfx/ui/items/weapons/melee/orc_spear.png -> .../gfx/ui/items/weapons/melee/ssu_orc_spear.png`
  - `gfx/ui/items/weapons/melee/orc_spear_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_orc_spear_70x70.png`
  - `gfx/ui/items/weapons/melee/polehammer_03.png -> .../gfx/ui/items/weapons/melee/ssu_polehammer_03.png`
  - `gfx/ui/items/weapons/melee/polehammer_03_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_polehammer_03_70x70.png`
  - `gfx/ui/items/weapons/melee/polemace_03.png -> .../gfx/ui/items/weapons/melee/ssu_polemace_03.png`
  - `gfx/ui/items/weapons/melee/polemace_03_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_polemace_03_70x70.png`
  - `gfx/ui/items/weapons/melee/swordlance_03.png -> .../gfx/ui/items/weapons/melee/ssu_swordlance_03.png`
  - `gfx/ui/items/weapons/melee/swordlance_03_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_swordlance_03_70x70.png`
  - `gfx/ui/items/weapons/melee/two_handed_miners_pick.png -> .../gfx/ui/items/weapons/melee/ssu_two_handed_miners_pick.png`
  - `gfx/ui/items/weapons/melee/two_handed_miners_pick_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_two_handed_miners_pick_70x70.png`
  - `gfx/ui/items/weapons/melee/wildmen_088.png -> .../gfx/ui/items/weapons/melee/ssu_wildmen_088.png`
  - `gfx/ui/items/weapons/melee/wildmen_088_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_wildmen_088_70x70.png`
  - `gfx/ui/items/weapons/melee/wildmen_089.png -> .../gfx/ui/items/weapons/melee/ssu_wildmen_089.png`
  - `gfx/ui/items/weapons/melee/wildmen_089_70x70.png -> .../gfx/ui/items/weapons/melee/ssu_wildmen_089_70x70.png`
  - `gfx/ui/items/weapons/ranged/dryad_bow.png -> .../gfx/ui/items/weapons/ranged/ssu_dryad_bow.png`
  - `gfx/ui/items/weapons/ranged/dryad_bow_70x70.png -> .../gfx/ui/items/weapons/ranged/ssu_dryad_bow_70x70.png`
  - `gfx/ui/items/weapons/ranged/huomao.png -> .../gfx/ui/items/weapons/ranged/ssu_firelance.png`
  - `gfx/ui/items/weapons/ranged/huomao_70.png -> .../gfx/ui/items/weapons/ranged/ssu_firelance_70.png`
  - `gfx/ui/racial/racial_ghost.png -> .../gfx/ui/racial/ssu_racial_ghost.png`
  - `gfx/ui/racial/racial_vampire.png -> .../gfx/ui/racial/ssu_racial_vampire.png`
  - `gfx/ui/traits/necro_fleshless.png -> .../gfx/ui/traits/ssu_necro_fleshless.png`
  - `gfx/ui/traits/necro_rotten_flesh.png -> .../gfx/ui/traits/ssu_necro_rotten_flesh.png`

- The brushes are now ssu_equipment, ssu_orcs, ssu_weapons, ssu_dryad_entities, ssu_necro_entities, ssu_orientation and ssu_weaponskills. Renamed 466 sprites inside them to ssu_*, sprites that share a vanilla or Legends name kept their names. Removed 71 sprites that nothing used, mostly left over from removed items
  - `brushes/chiru_equipment.brush -> .../brushes/ssu_equipment.brush`
  - `brushes/chiru_orcs.brush -> .../brushes/ssu_orcs.brush`
  - `brushes/chiru_weapons.brush -> .../brushes/ssu_weapons.brush`
  - `brushes/dryad_entities.brush -> .../brushes/ssu_dryad_entities.brush`
  - `brushes/necro_entities.brush -> .../brushes/ssu_necro_entities.brush`
  - `brushes/sellswords.brush -> .../brushes/ssu_orientation.brush`
  - `brushes/weaponskills.brush -> .../brushes/ssu_weaponskills.brush`
  - `gfx/chiru_equipment.png -> .../gfx/ssu_equipment.png`
  - `gfx/chiru_orcs.png -> .../gfx/ssu_orcs.png`
  - `gfx/chiru_weapons.png -> .../gfx/ssu_weapons.png`
  - `gfx/dryad_entities.png -> .../gfx/ssu_dryad_entities.png`
  - `gfx/necro_entities.png -> .../gfx/ssu_necro_entities.png`
  - `gfx/sellswords.png -> .../gfx/ssu_orientation.png`
  - `gfx/weaponskills.png -> .../gfx/ssu_weaponskills.png`
  - `gfx/ui/orientation/deathknight_orientation.png -> .../gfx/ui/orientation/ssu_deathknight_orientation.png`
  - `gfx/ui/orientation/infantry_orientation.png -> .../gfx/ui/orientation/ssu_infantry_orientation.png`
  - `gfx/ui/orientation/orc_grunt_orientation.png -> .../gfx/ui/orientation/ssu_orc_grunt_orientation.png`
  - `gfx/ui/orientation/orc_packleader_orientation.png -> .../gfx/ui/orientation/ssu_orc_packleader_orientation.png`
  - `gfx/ui/orientation/orc_pillager_orientation.png -> .../gfx/ui/orientation/ssu_orc_pillager_orientation.png`
  - `gfx/ui/orientation/orc_slaughterer_orientation.png -> .../gfx/ui/orientation/ssu_orc_slaughterer_orientation.png`
  - `gfx/ui/orientation/orientation_orcwarlock.png -> .../gfx/ui/orientation/ssu_orientation_orcwarlock.png`
  - `gfx/ui/orientation/orientation_retiredsoldier.png -> .../gfx/ui/orientation/ssu_orientation_retiredsoldier.png`
  - `gfx/ui/orientation/orientation_slayer.png -> .../gfx/ui/orientation/ssu_orientation_slayer.png`
  - `gfx/ui/orientation/ss01.png -> .../gfx/ui/orientation/ssu_orientation_01.png`
  - `gfx/ui/orientation/ss02.png -> .../gfx/ui/orientation/ssu_orientation_02.png`
  - `gfx/ui/orientation/ss03.png -> .../gfx/ui/orientation/ssu_orientation_03.png`
  - `gfx/ui/orientation/ss04.png -> .../gfx/ui/orientation/ssu_orientation_04.png`
  - `gfx/ui/orientation/ss05.png -> .../gfx/ui/orientation/ssu_orientation_05.png`
  - `gfx/ui/orientation/ss06.png -> .../gfx/ui/orientation/ssu_orientation_06.png`
  - `gfx/ui/orientation/ss07.png -> .../gfx/ui/orientation/ssu_orientation_07.png`
  - `gfx/ui/orientation/ss08.png -> .../gfx/ui/orientation/ssu_orientation_08.png`
  - `gfx/ui/orientation/ss09.png -> .../gfx/ui/orientation/ssu_orientation_09.png`
  - `gfx/ui/orientation/ss10.png -> .../gfx/ui/orientation/ssu_orientation_10.png`
  - `gfx/ui/orientation/ss11.png -> .../gfx/ui/orientation/ssu_orientation_11.png`
  - `gfx/ui/orientation/ss12.png -> .../gfx/ui/orientation/ssu_orientation_12.png`
  - `gfx/ui/orientation/ss13.png -> .../gfx/ui/orientation/ssu_orientation_13.png`
  - `gfx/ui/orientation/ss14.png -> .../gfx/ui/orientation/ssu_orientation_14.png`
  - `gfx/ui/orientation/ss15.png -> .../gfx/ui/orientation/ssu_orientation_15.png`
  - `gfx/ui/orientation/ss16.png -> .../gfx/ui/orientation/ssu_orientation_16.png`
  - `gfx/ui/orientation/ss_dryad_archer.png -> .../gfx/ui/orientation/ssu_dryad_archer.png`
  - `gfx/ui/orientation/ss_dryad_boss.png -> .../gfx/ui/orientation/ssu_dryad_boss.png`
  - `gfx/ui/orientation/ss_dryad_grunt.png -> .../gfx/ui/orientation/ssu_dryad_grunt.png`
  - `gfx/ui/orientation/ss_dryad_lindy.png -> .../gfx/ui/orientation/ssu_dryad_lindy.png`
  - `gfx/ui/orientation/ss_dryad_shaman.png -> .../gfx/ui/orientation/ssu_dryad_shaman.png`
  - `gfx/ui/orientation/ss_dryad_snake.png -> .../gfx/ui/orientation/ssu_dryad_snake.png`
  - `gfx/ui/orientation/ss_dryad_tamer.png -> .../gfx/ui/orientation/ssu_dryad_tamer.png`
  - `gfx/ui/orientation/ss_dryad_unhold.png -> .../gfx/ui/orientation/ssu_dryad_unhold.png`
  - `gfx/ui/orientation/ss_dryad_warrior.png -> .../gfx/ui/orientation/ssu_dryad_warrior.png`
  - `gfx/ui/orientation/ss_dryad_wolf.png -> .../gfx/ui/orientation/ssu_dryad_wolf.png`
  - `gfx/ui/orientation/ss_oathbringer.png -> .../gfx/ui/orientation/ssu_oathbringer.png`
  - `gfx/ui/orientation/yemanren_01_orientation.png -> .../gfx/ui/orientation/ssu_barbarian_01_orientation.png`
  - `gfx/ui/orientation/zombie_betrayer_orientation.png -> .../gfx/ui/orientation/ssu_zombie_betrayer_orientation.png`
  - `gfx/ui/orientation/oathbringer_orientation.png` (deleted)

- Ghost Vanish was registered with the Spectral Body script, it now uses its own
  - `mod_sellswords/config/ssu_necro_perk_defs.nut`

- SSU blueprints now use the Legends blueprint data format, the item, cost, ingredients and requirements are all in the new config file. The Lorekeeper blueprints keep their perk and background requirements
  - `mod_sellswords/config/ssu_z_blueprint_defs.nut` (new)
  - `scripts/crafting/blueprints/ssu_acid_flask_02_blueprint.nut`
  - `scripts/crafting/blueprints/ssu_gain_ap_potion_blueprint.nut`
  - `scripts/crafting/blueprints/ssu_horn_tabard_blueprint.nut`
  - `scripts/crafting/blueprints/ssu_hyena_helmet_layered_blueprint.nut`
  - `scripts/crafting/blueprints/ssu_lindwurm_helmet_layered_blueprint.nut`
  - `scripts/crafting/blueprints/ssu_necro_dog_body_blueprint.nut`
  - `scripts/crafting/blueprints/ssu_necro_human_body_blueprint.nut`
  - `scripts/crafting/blueprints/ssu_necro_human_bones_blueprint.nut`
  - `scripts/crafting/blueprints/ssu_necro_skeleton_potion_blueprint.nut`
  - `scripts/crafting/blueprints/ssu_necro_zombie_potion_blueprint.nut`
  - `scripts/crafting/blueprints/ssu_necro_dog_body_blueprint2.nut`
  - `scripts/crafting/blueprints/ssu_banquet_blueprint.nut -> .../scripts/crafting/blueprints/cooking/ssu_banquet_blueprint.nut`
  - `scripts/crafting/blueprints/ssu_salad_blueprint.nut -> .../scripts/crafting/blueprints/cooking/ssu_salad_blueprint.nut`

- Removed the eat in battle skills
  - `scripts/items/supplies/ssu_banquet_item.nut`
  - `scripts/items/supplies/ssu_salad_item.nut`

- The hound bonuses are one helper now cause of Legends changes
  - `mod_sellswords/hook_helper.nut`
  - `mod_sellswords/hooks/skills/actives/unleash_wardog.nut`
  - `mod_sellswords/hooks/skills/actives/unleash_wolf.nut`
  - `mod_sellswords/hooks/skills/actives/legend_unleash_animal_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_unleash_bear_skill.nut`
  - `mod_sellswords/hooks/items/accessory/legend_accessory_dog.nut`

- No longer replaces the Legends named plate layer list, SSU layers are added to the combined named lists as well
  - `mod_sellswords/config/ssu_items.nut`

- Summon Skeleton uses SSU copies of the three summoned skeletons and their stats due to being cut from Legends 19.5
  - `scripts/entity/tactical/ssu_necro_skeleton_high.nut` (new)
  - `scripts/entity/tactical/ssu_necro_skeleton_med.nut` (new)
  - `scripts/entity/tactical/ssu_necro_skeleton_low.nut` (new)
  - `mod_sellswords/config/ssu_necro_consts.nut`
  - `scripts/skills/actives/ssu_necro_summon_skeleton.nut`
  - `scripts/scenarios/world/ssu_necro_lorekeeper_scenario.nut`

- Removed two overrides that were plain copies of the Legends function
  - `mod_sellswords/hooks/items/legend_armor/legend_armor.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/schrat_potion_effect.nut`

- Removed the sword ambition events (goodbye original Sellswords)
  - `scripts/events/events/ssu_swordsambiton_event_1.nut` (deleted)
  - `scripts/events/events/ssu_swordsambiton_event_2.nut` (deleted)
  - `scripts/events/events/ssu_swordsambiton_event_3.nut` (deleted)
  - `scripts/events/events/ssu_swordsambiton_event_4.nut` (deleted)
  - `scripts/events/events/ssu_swordsambiton_event_5.nut` (deleted)
  - `scripts/events/events/ssu_swordsambiton_event_6.nut` (deleted)
  - `scripts/events/events/ssu_swordsambiton_event_7.nut` (deleted)

- Removed the SSU copy of the tournament event
  - `scripts/events/events/legend_tournament_enter_event.nut` (deleted)

- Removed the Dryad faction action that pointed at a script the mod never had, Dryad parties still spawn through the beast roamers hook
  - `mod_sellswords/config/ssu_factions.nut`

- Removed the SSU beast layers (guess who yoinked them)
  - `scripts/items/legend_armor/plate/ssu_mountain_armor.nut` (deleted)
  - `scripts/items/legend_armor/plate/ssu_named_mountain_armor.nut` (deleted)
  - `scripts/items/legend_armor/plate/ssu_skin_armor.nut` (deleted)
  - `scripts/items/legend_armor/plate/ssu_named_skin_armor.nut` (deleted)
  - `scripts/items/legend_helmets/helm/ssu_mountain_helmet.nut` (deleted)
  - `scripts/items/legend_helmets/helm/ssu_named_mountain_helmet.nut` (deleted)
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/chest/legend_mountain_armor_blueprint.nut` (deleted)
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/chest/legend_skin_armor_blueprint.nut` (deleted)
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/helmet/legend_mountain_helmet_blueprint.nut` (deleted)
  - `gfx/ui/items/legend_helmets/ssu_icon_mountain_helmet_00.png` (deleted)
  - `gfx/ui/items/legend_helmets/ssu_icon_mountain_helmet_01.png` (deleted)
  - `mod_sellswords/hooks/config/blueprints.nut`
  - `mod_sellswords/config/ssu_armors.nut`
  - `mod_sellswords/config/ssu_helmets.nut`
  - `scripts/entity/world/locations/ssu_ss_camp_location.nut`
  - `brushes/ssu_equipment.brush`
  - `gfx/ssu_equipment.png`

- Removed images that nothing used
  - `gfx/skills/active_cr_01.png` (deleted)
  - `gfx/skills/active_cr_01_sw.png` (deleted)
  - `gfx/skills/active_cr_02.png` (deleted)
  - `gfx/skills/active_cr_02_sw.png` (deleted)
  - `gfx/skills/active_cr_04.png` (deleted)
  - `gfx/ui/items/helmets/inventory_helmet_cr517.png` (deleted)
  - `gfx/ui/perks/crTrumpcard.png` (deleted)
  - `gfx/ui/perks/crTrumpcard_bw.png` (deleted)

- Every text the mod shows is now in mod_sellswords\strings.nut, which loads before everything else. The name lists, perk names, perk descriptions and the 119 enemy names moved there as well and get filled in by ::Mod_Sellswords.text. A translation mod loads after SSU, changes the entries and calls ::Mod_Sellswords.refreshStrings() to reset them
  - `mod_sellswords/strings.nut` (new)
  - `mod_sellswords/load.nut`
  - `mod_sellswords/config/ssu_a_character_names.nut` (deleted)
  - `mod_sellswords/config/ssu_strings.nut` (deleted)
  - `mod_sellswords/config/ssu_necro_consts.nut`
  - `mod_sellswords/config/ssu_necro_perk_defs.nut`
  - `mod_sellswords/hooks/config/strings.nut`
  - `mod_sellswords/config/ssu_a_global.nut`
  - `mod_sellswords/config/ssu_necro_perk_trees.nut`
  - `mod_sellswords/config/ssu_z_perks_tree_special.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_class.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_magic.nut`
  - `mod_sellswords/hooks/contracts/contracts/barbarian_king_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/break_greenskin_siege_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/confront_warlord_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/conquer_holy_site_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/conquer_holy_site_southern_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/decisive_battle_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/defend_holy_site_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/defend_holy_site_southern_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/deliver_item_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/free_greenskin_prisoners_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/hold_chokepoint_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/last_stand_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/legend_barbarian_prisoner_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/legend_deliver_money_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/privateering_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/return_item_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/siege_fortification_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/tutorial_contract.nut`
  - `mod_sellswords/hooks/entity/tactical/legend_skeleton.nut`
  - `mod_sellswords/hooks/entity/tactical/legend_zombie.nut`
  - `mod_sellswords/hooks/entity/tactical/tactical_entity_manager.nut`
  - `mod_sellswords/hooks/entity/world/entity_manager.nut`
  - `mod_sellswords/hooks/entity/world/locations/legendary/black_monolith_location.nut`
  - `mod_sellswords/hooks/events/events/dlc2/witchhut_destroyed_event.nut`
  - `mod_sellswords/hooks/events/events/dlc4/location/tundra_elk_destroyed_event.nut`
  - `mod_sellswords/hooks/events/events/dlc8/lindwurm_slayer_event.nut`
  - `mod_sellswords/hooks/events/events/dlc8/oathbreaker_event.nut`
  - `mod_sellswords/hooks/events/events/dlc8/oathtakers_all_oaths_complete_event.nut`
  - `mod_sellswords/hooks/events/events/legends/legend_mummy_enter_event.nut`
  - `mod_sellswords/hooks/events/events/special/ambition_fulfilled_event.nut`
  - `mod_sellswords/hooks/factions/actions/patrol_roads_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_bandit_ambushers_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_barbarian_ambushers_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_barbarian_roamers_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_beast_roamers_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_caravan_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_citystate_army_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_greenskin_army_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_military_army_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_nomad_ambushers_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_nomad_roamers_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_supplies_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_undead_ambushers_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_undead_army_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_undead_roamers_action.nut`
  - `mod_sellswords/hooks/items/accessory/legend_heartwood_sap_flask_item.nut`
  - `mod_sellswords/hooks/items/accessory/legend_hexen_ichor_potion_item.nut`
  - `mod_sellswords/hooks/items/accessory/legend_skin_ghoul_blood_flask_item.nut`
  - `mod_sellswords/hooks/items/accessory/legend_stollwurm_blood_flask_item.nut`
  - `mod_sellswords/hooks/items/accessory/sergeant_badge_item.nut`
  - `mod_sellswords/hooks/items/ammo/legend_armor_piercing_arrows.nut`
  - `mod_sellswords/hooks/items/ammo/legend_armor_piercing_bolts.nut`
  - `mod_sellswords/hooks/items/ammo/legend_broad_head_arrows.nut`
  - `mod_sellswords/hooks/items/ammo/legend_broad_head_bolts.nut`
  - `mod_sellswords/hooks/items/ammo/legend_large_armor_piercing_arrows.nut`
  - `mod_sellswords/hooks/items/ammo/legend_large_armor_piercing_bolts.nut`
  - `mod_sellswords/hooks/items/ammo/legend_large_broad_head_arrows.nut`
  - `mod_sellswords/hooks/items/ammo/legend_large_broad_head_bolts.nut`
  - `mod_sellswords/hooks/items/tools/player_banner.nut`
  - `mod_sellswords/hooks/items/trade/legend_cooking_spices_trade_item.nut`
  - `mod_sellswords/hooks/items/weapons/barbarians/skull_hammer.nut`
  - `mod_sellswords/hooks/items/weapons/greenskins/legend_man_mangler.nut`
  - `mod_sellswords/hooks/items/weapons/greenskins/legend_meat_hacker.nut`
  - `mod_sellswords/hooks/items/weapons/legendary/lightbringer_sword.nut`
  - `mod_sellswords/hooks/items/weapons/named/legend_named_longsword.nut`
  - `mod_sellswords/hooks/scenarios/world/anatomists_scenario.nut`
  - `mod_sellswords/hooks/scenarios/world/beast_hunters_scenario.nut`
  - `mod_sellswords/hooks/scenarios/world/cultists_scenario.nut`
  - `mod_sellswords/hooks/scenarios/world/gladiators_scenario.nut`
  - `mod_sellswords/hooks/scenarios/world/legends_noble_scenario.nut`
  - `mod_sellswords/hooks/scenarios/world/legends_rangers_scenario.nut`
  - `mod_sellswords/hooks/scenarios/world/legends_troupe_scenario.nut`
  - `mod_sellswords/hooks/scenarios/world/manhunters_scenario.nut`
  - `mod_sellswords/hooks/scenarios/world/trader_scenario.nut`
  - `mod_sellswords/hooks/skills/actives/aimed_shot.nut`
  - `mod_sellswords/hooks/skills/actives/bandage_ally_skill.nut`
  - `mod_sellswords/hooks/skills/actives/bash.nut`
  - `mod_sellswords/hooks/skills/actives/charm_skill.nut`
  - `mod_sellswords/hooks/skills/actives/chop.nut`
  - `mod_sellswords/hooks/skills/actives/disarm_skill.nut`
  - `mod_sellswords/hooks/skills/actives/ghastly_touch.nut`
  - `mod_sellswords/hooks/skills/actives/hand_to_hand.nut`
  - `mod_sellswords/hooks/skills/actives/hex_skill.nut`
  - `mod_sellswords/hooks/skills/actives/hook.nut`
  - `mod_sellswords/hooks/skills/actives/horrific_scream.nut`
  - `mod_sellswords/hooks/skills/actives/ignite_firelance_skill.nut`
  - `mod_sellswords/hooks/skills/actives/indomitable.nut`
  - `mod_sellswords/hooks/skills/actives/knock_out.nut`
  - `mod_sellswords/hooks/skills/actives/knock_over_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_chain_lightning_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_cheer_on_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_choke_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_coordinated_volleys_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_demon_hound_bite_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_gruesome_feast_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_halberd_smite_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_miasma_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_piercing_bolt_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_safeguard_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_sling_heavy_stone_skill.nut`
  - `mod_sellswords/hooks/skills/actives/lunge_skill.nut`
  - `mod_sellswords/hooks/skills/actives/miasma_skill.nut`
  - `mod_sellswords/hooks/skills/actives/puncture.nut`
  - `mod_sellswords/hooks/skills/actives/raise_undead.nut`
  - `mod_sellswords/hooks/skills/actives/release_falcon_skill.nut`
  - `mod_sellswords/hooks/skills/actives/shieldwall.nut`
  - `mod_sellswords/hooks/skills/actives/slash_lightning.nut`
  - `mod_sellswords/hooks/skills/actives/strike_skill.nut`
  - `mod_sellswords/hooks/skills/actives/throw_dirt_skill.nut`
  - `mod_sellswords/hooks/skills/actives/zombie_bite.nut`
  - `mod_sellswords/hooks/skills/backgrounds/anatomist_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/brawler_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_beggar_commander_op_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_berserker_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_druid_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_husk_background.nut`
  - `mod_sellswords/hooks/skills/effects/alp_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/ancient_priest_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/bleeding_effect.nut`
  - `mod_sellswords/hooks/skills/effects/dazed_effect.nut`
  - `mod_sellswords/hooks/skills/effects/debilitating_attack_effect.nut`
  - `mod_sellswords/hooks/skills/effects/direwolf_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/disarmed_effect.nut`
  - `mod_sellswords/hooks/skills/effects/distracted_effect.nut`
  - `mod_sellswords/hooks/skills/effects/fallen_hero_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/geist_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/goblin_grunt_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/goblin_overseer_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/honor_guard_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/horrified_effect.nut`
  - `mod_sellswords/hooks/skills/effects/hyena_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/indomitable_effect.nut`
  - `mod_sellswords/hooks/skills/effects/insect_swarm_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_beer_buzz_effect .nut`
  - `mod_sellswords/hooks/skills/effects/legend_coordinating_volleys_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_grappled_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_mead_warmth_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_return_favor_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_safeguarding_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_skin_ghoul_blood_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_wine_tipsy_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_zombie_poison_effect.nut`
  - `mod_sellswords/hooks/skills/effects/lindwurm_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/nachzehrer_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/necrosavant_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/net_effect.nut`
  - `mod_sellswords/hooks/skills/effects/orc_berserker_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/orc_warlord_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/orc_warrior_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/orc_young_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/overwhelmed_effect.nut`
  - `mod_sellswords/hooks/skills/effects/schrat_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/serpent_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/shieldwall_effect.nut`
  - `mod_sellswords/hooks/skills/effects/skeleton_warrior_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/staggered_effect.nut`
  - `mod_sellswords/hooks/skills/effects/stunned_effect.nut`
  - `mod_sellswords/hooks/skills/effects/unhold_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/wiederganger_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/withered_effect.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_balance.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_escape_artist.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_in_the_zone.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_last_stand.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_lithe.nut`
  - `mod_sellswords/hooks/skills/racial/ghost_racial.nut`
  - `mod_sellswords/hooks/skills/racial/legend_mummy_racial.nut`
  - `mod_sellswords/hooks/skills/racial/skeleton_racial.nut`
  - `mod_sellswords/hooks/skills/racial/vampire_racial.nut`
  - `mod_sellswords/hooks/skills/special/double_grip.nut`
  - `mod_sellswords/hooks/skills/traits/huge_trait.nut`
  - `mod_sellswords/hooks/skills/traits/oath_of_fortification_trait.nut`
  - `mod_sellswords/hooks/skills/traits/oath_of_honor_trait.nut`
  - `mod_sellswords/hooks/skills/traits/oath_of_sacrifice_trait.nut`
  - `mod_sellswords/hooks/skills/traits/oath_of_valor_trait.nut`
  - `mod_sellswords/hooks/skills/traits/oath_of_wrath_trait.nut`
  - `mod_sellswords/hooks/skills/traits/old_trait.nut`
  - `mod_sellswords/hooks/ui/screens/tooltip/tooltip_events.nut`
  - `scripts/ai/tactical/behaviors/ssu_necro_ai_spawn_ghost_fragment.nut`
  - `scripts/contracts/contracts/ssu_destroy_rebellions_contract.nut`
  - `scripts/contracts/contracts/ssu_explore_treasures_contract.nut`
  - `scripts/contracts/contracts/ssu_purge_infection_contract.nut`
  - `scripts/encounters/events/ssu_anatomist_recruit_encounter.nut`
  - `scripts/entity/tactical/enemies/ssu_deathknight.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_lindy.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_lindy_tail.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_snake.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_unhold.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_wolf.nut`
  - `scripts/entity/tactical/enemies/ssu_fallenbetrayer.nut`
  - `scripts/entity/tactical/enemies/ssu_necro_ghost_praetorian_boss.nut`
  - `scripts/entity/tactical/enemies/ssu_necro_ghost_praetorian_boss_fragment.nut`
  - `scripts/entity/tactical/enemies/ssu_zombieswordmaster.nut`
  - `scripts/entity/tactical/humans/ssu_paladin_guest.nut`
  - `scripts/entity/tactical/humans/ssu_sergeant_guest.nut`
  - `scripts/entity/tactical/ssu_necro_undead_player.nut`
  - `scripts/entity/tactical/ssu_necro_zombie_dog.nut`
  - `scripts/entity/world/locations/ssu_bandit_camp_location.nut`
  - `scripts/entity/world/locations/ssu_bandit_ruins_location.nut`
  - `scripts/entity/world/locations/ssu_dryad_tree_location.nut`
  - `scripts/entity/world/locations/ssu_necro_kriegsgeist_location.nut`
  - `scripts/entity/world/locations/ssu_orc_fortress_location.nut`
  - `scripts/entity/world/locations/ssu_ss_camp_location.nut`
  - `scripts/events/events/dlc6/location/ssu_necro_sunken_library_event.nut`
  - `scripts/events/events/special/ssu_check_difficulty_event.nut`
  - `scripts/events/events/ssu_companion_event.nut`
  - `scripts/events/events/ssu_dryad_event.nut`
  - `scripts/events/events/ssu_dryad_tree_enter_event.nut`
  - `scripts/events/events/ssu_necro_kriegsgeist_castle_enter_event.nut`
  - `scripts/events/events/ssu_necro_lorekeeper_intro_event.nut`
  - `scripts/events/events/ssu_necro_recruit_undead_event.nut`
  - `scripts/events/events/ssu_orc_fortress_destroyed_event.nut`
  - `scripts/events/events/ssu_sellswords_intro_event.nut`
  - `scripts/events/events/ssu_volunteer_event.nut`
  - `scripts/items/accessory/ssu_militia_armband_item.nut`
  - `scripts/items/ammo/ssu_dryad_forest_heart_ammo.nut`
  - `scripts/items/ammo/ssu_quiver_of_bleeding_arrows.nut`
  - `scripts/items/ammo/ssu_quiver_of_bleeding_bolts.nut`
  - `scripts/items/ammo/ssu_quiver_of_fire_arrows.nut`
  - `scripts/items/ammo/ssu_quiver_of_fire_bolts.nut`
  - `scripts/items/ammo/ssu_quiver_of_freezing_arrows.nut`
  - `scripts/items/ammo/ssu_quiver_of_freezing_bolts.nut`
  - `scripts/items/ammo/ssu_quiver_of_phantom_arrows.nut`
  - `scripts/items/ammo/ssu_quiver_of_phantom_bolts.nut`
  - `scripts/items/ammo/ssu_quiver_of_poisoned_arrows.nut`
  - `scripts/items/ammo/ssu_quiver_of_poisoned_bolts.nut`
  - `scripts/items/armor/greenskins/ssu_orc_berserker_light_armor.nut`
  - `scripts/items/armor/greenskins/ssu_orc_berserker_medium_armor.nut`
  - `scripts/items/armor/greenskins/ssu_orc_grunt_heavy_armor.nut`
  - `scripts/items/armor/greenskins/ssu_orc_grunt_light_armor.nut`
  - `scripts/items/armor/greenskins/ssu_orc_grunt_medium_armor.nut`
  - `scripts/items/armor/greenskins/ssu_orc_packleader_heavy_armor.nut`
  - `scripts/items/armor/greenskins/ssu_orc_packleader_light_armor.nut`
  - `scripts/items/armor/greenskins/ssu_orc_packleader_medium_armor.nut`
  - `scripts/items/armor/ssu_guerdan_armor.nut`
  - `scripts/items/helmets/ssu_helmet_orc_bear_head_helm.nut`
  - `scripts/items/helmets/ssu_helmet_orc_bone_helm.nut`
  - `scripts/items/helmets/ssu_helmet_orc_faceplate_helm.nut`
  - `scripts/items/helmets/ssu_helmet_orc_packleader_heavy_helm.nut`
  - `scripts/items/helmets/ssu_helmet_orc_packleader_medium_helm.nut`
  - `scripts/items/legend_armor/armor_upgrades/ssu_dryad_pauldrons_archer.nut`
  - `scripts/items/legend_armor/armor_upgrades/ssu_dryad_pauldrons_grunt.nut`
  - `scripts/items/legend_armor/armor_upgrades/ssu_dryad_pauldrons_shaman.nut`
  - `scripts/items/legend_armor/armor_upgrades/ssu_dryad_pauldrons_tamer.nut`
  - `scripts/items/legend_armor/armor_upgrades/ssu_dryad_pauldrons_warrior.nut`
  - `scripts/items/legend_armor/chain/ssu_armor_hauberk_sleevless_named.nut`
  - `scripts/items/legend_armor/chain/ssu_dryad_chain_archer.nut`
  - `scripts/items/legend_armor/chain/ssu_dryad_chain_grunt.nut`
  - `scripts/items/legend_armor/chain/ssu_dryad_chain_shaman.nut`
  - `scripts/items/legend_armor/chain/ssu_dryad_chain_tamer.nut`
  - `scripts/items/legend_armor/chain/ssu_dryad_chain_warrior.nut`
  - `scripts/items/legend_armor/cloak/ssu_dryad_cloak_archer.nut`
  - `scripts/items/legend_armor/cloak/ssu_dryad_cloak_grunt.nut`
  - `scripts/items/legend_armor/cloak/ssu_dryad_cloak_shaman.nut`
  - `scripts/items/legend_armor/cloak/ssu_dryad_cloak_tamer.nut`
  - `scripts/items/legend_armor/cloak/ssu_dryad_cloak_warrior.nut`
  - `scripts/items/legend_armor/cloak/ssu_necro_embalmbed_soldier_body.nut`
  - `scripts/items/legend_armor/cloak/ssu_necro_lorekeeper_body.nut`
  - `scripts/items/legend_armor/cloth/ssu_dryad_cloth.nut`
  - `scripts/items/legend_armor/plate/ssu_adorned_heavy_plate.nut`
  - `scripts/items/legend_armor/plate/ssu_adorned_mail_shirt.nut`
  - `scripts/items/legend_armor/plate/ssu_adorned_warriors_plate.nut`
  - `scripts/items/legend_armor/plate/ssu_dryad_plate_archer.nut`
  - `scripts/items/legend_armor/plate/ssu_dryad_plate_grunt.nut`
  - `scripts/items/legend_armor/plate/ssu_dryad_plate_shaman.nut`
  - `scripts/items/legend_armor/plate/ssu_dryad_plate_tamer.nut`
  - `scripts/items/legend_armor/plate/ssu_dryad_plate_warrior.nut`
  - `scripts/items/legend_armor/plate/ssu_emperors_armor.nut`
  - `scripts/items/legend_armor/plate/ssu_ijirok_armor.nut`
  - `scripts/items/legend_armor/plate/ssu_leather_lamellar_harness_heavy_rotten.nut`
  - `scripts/items/legend_armor/plate/ssu_leather_lamellar_heavy_rotten.nut`
  - `scripts/items/legend_armor/plate/ssu_lindwurm_armor.nut`
  - `scripts/items/legend_armor/plate/ssu_named_heraldic_mail.nut`
  - `scripts/items/legend_armor/plate/ssu_named_lindwurm_armor.nut`
  - `scripts/items/legend_armor/plate/ssu_named_noble_mail_armor.nut`
  - `scripts/items/legend_armor/plate/ssu_named_plated_mail_hauberk.nut`
  - `scripts/items/legend_armor/plate/ssu_named_sellswords_armor.nut`
  - `scripts/items/legend_armor/tabard/ssu_horn_tabard.nut`
  - `scripts/items/legend_armor/tabard/ssu_necro_embalmbed_priest_body.nut`
  - `scripts/items/legend_helmets/helm/ssu_adorned_closed_flat_top_with_mail.nut`
  - `scripts/items/legend_helmets/helm/ssu_adorned_full_helm.nut`
  - `scripts/items/legend_helmets/helm/ssu_death_knight_great_helm.nut`
  - `scripts/items/legend_helmets/helm/ssu_death_knight_great_helm_02.nut`
  - `scripts/items/legend_helmets/helm/ssu_dryad_helm_archer.nut`
  - `scripts/items/legend_helmets/helm/ssu_dryad_helm_shaman.nut`
  - `scripts/items/legend_helmets/helm/ssu_dryad_helm_tamer.nut`
  - `scripts/items/legend_helmets/helm/ssu_dryad_helm_warrior.nut`
  - `scripts/items/legend_helmets/helm/ssu_emperors_countenance.nut`
  - `scripts/items/legend_helmets/helm/ssu_helmet_orc_bear_head_helm.nut`
  - `scripts/items/legend_helmets/helm/ssu_helmet_orc_bone_helm.nut`
  - `scripts/items/legend_helmets/helm/ssu_helmet_orc_faceplate_helm.nut`
  - `scripts/items/legend_helmets/helm/ssu_helmet_orc_packleader_heavy_helm.nut`
  - `scripts/items/legend_helmets/helm/ssu_helmet_orc_packleader_medium_helm.nut`
  - `scripts/items/legend_helmets/helm/ssu_ijirok_helmet.nut`
  - `scripts/items/legend_helmets/helm/ssu_knightly_fullhelm.nut`
  - `scripts/items/legend_helmets/helm/ssu_lindwurm_helmet.nut`
  - `scripts/items/legend_helmets/helm/ssu_named_conic_helmet.nut`
  - `scripts/items/legend_helmets/helm/ssu_named_lindwurm_helmet.nut`
  - `scripts/items/legend_helmets/helm/ssu_named_nordic_helmet.nut`
  - `scripts/items/legend_helmets/helm/ssu_named_red_and_gold_band_helmet.nut`
  - `scripts/items/legend_helmets/helm/ssu_named_steppe_helmet_with_mail.nut`
  - `scripts/items/legend_helmets/helmets/ssu_femaleknight_helmet.nut`
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_enclave_armet.nut`
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_enclave_great_bascinet.nut`
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_enclave_great_helm.nut`
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_enclave_great_helm_late.nut`
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_enclave_venitian_bascinet.nut`
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_frogmouth_faceplate.nut`
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_armet.nut`
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_armet_heavy.nut`
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_faceplate_01.nut`
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_faceplate_02.nut`
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_faceplate_heavy_01.nut`
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_faceplate_heavy_02.nut`
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_frogmouth.nut`
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_frogmouth_heavy.nut`
  - `scripts/items/legend_helmets/helmets/ssu_knight_faction_helm_great_helm_heavy.nut`
  - `scripts/items/legend_helmets/hood/ssu_dryad_horns.nut`
  - `scripts/items/legend_helmets/top/ssu_helmet_ancient_beard_mask.nut`
  - `scripts/items/legend_helmets/top/ssu_helmet_ancient_mask.nut`
  - `scripts/items/legend_helmets/top/ssu_helmet_barbarian_berserker.nut`
  - `scripts/items/legend_helmets/top/ssu_named_mask.nut`
  - `scripts/items/legend_helmets/vanity/ssu_adorned_closed_flat_top_with_mail_vanity.nut`
  - `scripts/items/legend_helmets/vanity/ssu_adorned_heavy_vanity.nut`
  - `scripts/items/legend_helmets/vanity/ssu_death_knight_vanity.nut`
  - `scripts/items/legend_helmets/vanity/ssu_dryad_mask.nut`
  - `scripts/items/legend_helmets/vanity/ssu_hyena_helm.nut`
  - `scripts/items/legend_helmets/vanity/ssu_necro_lorekeeper_head.nut`
  - `scripts/items/legend_helmets/vanity/ssu_southern_wrap_vanity.nut`
  - `scripts/items/misc/anatomist/ssu_alp_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_demon_alp_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_direwolf_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_goblin_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_greenwood_schrat_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_lindwurm_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_nachzehrer_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_necro_necrosavant_lord_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_necro_necrosavant_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_orc_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_orc_warlord_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_redback_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_rock_unhold_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_schrat_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_serpent_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_skin_ghoul_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_stollwurm_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_unhold_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_webknecht_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_white_direwolf_sequence_item.nut`
  - `scripts/items/misc/ssu_ap_potion_item.nut`
  - `scripts/items/misc/ssu_necro_skeleton_potion.nut`
  - `scripts/items/misc/ssu_necro_zombie_potion.nut`
  - `scripts/items/spawns/ssu_necro_zombie_dog.nut`
  - `scripts/items/supplies/ssu_banquet_item.nut`
  - `scripts/items/supplies/ssu_salad_item.nut`
  - `scripts/items/tools/ssu_acid_flask_item_02.nut`
  - `scripts/items/weapons/barbarians/ssu_barbarian_hammer.nut`
  - `scripts/items/weapons/barbarians/ssu_barbarian_mace.nut`
  - `scripts/items/weapons/barbarians/ssu_twinaxes_t1.nut`
  - `scripts/items/weapons/barbarians/ssu_twinaxes_t2.nut`
  - `scripts/items/weapons/barbarians/ssu_twinaxes_t3.nut`
  - `scripts/items/weapons/barbarians/ssu_twincleavers_t1.nut`
  - `scripts/items/weapons/barbarians/ssu_twincleavers_t2.nut`
  - `scripts/items/weapons/dryad/ssu_dryad_bow.nut`
  - `scripts/items/weapons/dryad/ssu_dryad_cleaver.nut`
  - `scripts/items/weapons/dryad/ssu_dryad_flail.nut`
  - `scripts/items/weapons/dryad/ssu_dryad_spear.nut`
  - `scripts/items/weapons/dryad/ssu_dryad_staff.nut`
  - `scripts/items/weapons/greenskins/ssu_goblin_axe.nut`
  - `scripts/items/weapons/greenskins/ssu_orc_mace.nut`
  - `scripts/items/weapons/greenskins/ssu_orc_spear.nut`
  - `scripts/items/weapons/greenskins/ssu_orc_staff.nut`
  - `scripts/items/weapons/greenskins/ssu_orc_sword.nut`
  - `scripts/items/weapons/named/ssu_named_bastardsword.nut`
  - `scripts/items/weapons/named/ssu_named_fan_axe.nut`
  - `scripts/items/weapons/named/ssu_named_goedendag.nut`
  - `scripts/items/weapons/named/ssu_named_katar.nut`
  - `scripts/items/weapons/named/ssu_named_orc_axe_infantry.nut`
  - `scripts/items/weapons/named/ssu_named_orc_hammer_2h.nut`
  - `scripts/items/weapons/named/ssu_named_orc_mace_2h.nut`
  - `scripts/items/weapons/named/ssu_named_orc_sword_1h.nut`
  - `scripts/items/weapons/named/ssu_named_orc_sword_2h.nut`
  - `scripts/items/weapons/named/ssu_named_spontoon.nut`
  - `scripts/items/weapons/named/ssu_named_staff.nut`
  - `scripts/items/weapons/named/ssu_named_twinaxes.nut`
  - `scripts/items/weapons/named/ssu_named_twincleavers.nut`
  - `scripts/items/weapons/special/ssu_legendary_axe.nut`
  - `scripts/items/weapons/special/ssu_legendary_cleaver.nut`
  - `scripts/items/weapons/special/ssu_legendary_dagger.nut`
  - `scripts/items/weapons/special/ssu_legendary_hammer.nut`
  - `scripts/items/weapons/special/ssu_legendary_spear.nut`
  - `scripts/items/weapons/special/ssu_legendary_sword.nut`
  - `scripts/items/weapons/ssu_advancedfirelance.nut`
  - `scripts/items/weapons/ssu_heavy_goedendag.nut`
  - `scripts/items/weapons/ssu_heavy_mining_pick.nut`
  - `scripts/items/weapons/ssu_kriegsmesser.nut`
  - `scripts/items/weapons/ssu_longaxe.nut`
  - `scripts/items/weapons/ssu_necro_lorekeeper_book.nut`
  - `scripts/items/weapons/ssu_polehammer.nut`
  - `scripts/items/weapons/ssu_polemace.nut`
  - `scripts/items/weapons/ssu_ranged_flail.nut`
  - `scripts/items/weapons/ssu_spontoon01.nut`
  - `scripts/items/weapons/ssu_spontoon02.nut`
  - `scripts/items/weapons/ssu_spontoon03.nut`
  - `scripts/items/weapons/ssu_swordlance.nut`
  - `scripts/scenarios/world/ssu_dryad_scenario.nut`
  - `scripts/scenarios/world/ssu_lone_wolf_easy_scenario.nut`
  - `scripts/scenarios/world/ssu_necro_lorekeeper_scenario.nut`
  - `scripts/scenarios/world/ssu_sellswords_scenario.nut`
  - `scripts/skills/actives/ssu_banner_wave.nut`
  - `scripts/skills/actives/ssu_bone_cleaver_flurry.nut`
  - `scripts/skills/actives/ssu_bone_cleaver_slash.nut`
  - `scripts/skills/actives/ssu_bone_cleaver_swing.nut`
  - `scripts/skills/actives/ssu_charge.nut`
  - `scripts/skills/actives/ssu_clarity_skill.nut`
  - `scripts/skills/actives/ssu_dryad_forest_blessing.nut`
  - `scripts/skills/actives/ssu_dryad_natural_regrowth.nut`
  - `scripts/skills/actives/ssu_dryad_summon_lindy.nut`
  - `scripts/skills/actives/ssu_dryad_summon_snake.nut`
  - `scripts/skills/actives/ssu_dryad_summon_unhold.nut`
  - `scripts/skills/actives/ssu_dryad_summon_wolf.nut`
  - `scripts/skills/actives/ssu_earth_hammer_smite_skill.nut`
  - `scripts/skills/actives/ssu_ghost_spear_strike.nut`
  - `scripts/skills/actives/ssu_hook_skill.nut`
  - `scripts/skills/actives/ssu_howl_player.nut`
  - `scripts/skills/actives/ssu_jab.nut`
  - `scripts/skills/actives/ssu_necro_banshee_scream.nut`
  - `scripts/skills/actives/ssu_necro_ghost_collect_fragment_skill.nut`
  - `scripts/skills/actives/ssu_necro_ghost_phase_through.nut`
  - `scripts/skills/actives/ssu_necro_ghost_possess.nut`
  - `scripts/skills/actives/ssu_necro_horrific_scream.nut`
  - `scripts/skills/actives/ssu_necro_insect_breath.nut`
  - `scripts/skills/actives/ssu_necro_raise_all_undead.nut`
  - `scripts/skills/actives/ssu_necro_summon_skeleton.nut`
  - `scripts/skills/actives/ssu_necro_summon_zombie.nut`
  - `scripts/skills/actives/ssu_necro_summon_zombie_dog.nut`
  - `scripts/skills/actives/ssu_overwhelm_attack.nut`
  - `scripts/skills/actives/ssu_rapidmarch_skill.nut`
  - `scripts/skills/actives/ssu_staff_sweep.nut`
  - `scripts/skills/actives/ssu_stamina_skill.nut`
  - `scripts/skills/actives/ssu_strike.nut`
  - `scripts/skills/actives/ssu_throw_acid_flask_02.nut`
  - `scripts/skills/actives/ssu_throw_net_free.nut`
  - `scripts/skills/actives/ssu_twinaxes_1.nut`
  - `scripts/skills/actives/ssu_twinaxes_2.nut`
  - `scripts/skills/actives/ssu_twincleavers_1.nut`
  - `scripts/skills/actives/ssu_twincleavers_2.nut`
  - `scripts/skills/actives/ssu_whip.nut`
  - `scripts/skills/backgrounds/ssu_dryad_archer_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_avatar_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_grunt_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_shaman_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_tamer_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_warrior_background.nut`
  - `scripts/skills/backgrounds/ssu_necro_ancient_auxiliary.nut`
  - `scripts/skills/backgrounds/ssu_necro_ancient_honour_guard.nut`
  - `scripts/skills/backgrounds/ssu_necro_ancient_legionary.nut`
  - `scripts/skills/backgrounds/ssu_necro_banshee.nut`
  - `scripts/skills/backgrounds/ssu_necro_embalmbed_priest.nut`
  - `scripts/skills/backgrounds/ssu_necro_embalmbed_slave.nut`
  - `scripts/skills/backgrounds/ssu_necro_embalmbed_soldier.nut`
  - `scripts/skills/backgrounds/ssu_necro_fallen_hero.nut`
  - `scripts/skills/backgrounds/ssu_necro_ghost.nut`
  - `scripts/skills/backgrounds/ssu_necro_lorekeeper.nut`
  - `scripts/skills/backgrounds/ssu_necro_necrosavant.nut`
  - `scripts/skills/backgrounds/ssu_necro_skeledog.nut`
  - `scripts/skills/backgrounds/ssu_necro_zombie.nut`
  - `scripts/skills/backgrounds/ssu_sellsword_background.nut`
  - `scripts/skills/effects/ssu_acid_effect_strong.nut`
  - `scripts/skills/effects/ssu_adrenaline_consequential_effect.nut`
  - `scripts/skills/effects/ssu_armor_fatigue_recovery_effect.nut`
  - `scripts/skills/effects/ssu_bandage_effect.nut`
  - `scripts/skills/effects/ssu_bleeding_arrows_effect.nut`
  - `scripts/skills/effects/ssu_bolstered_effect.nut`
  - `scripts/skills/effects/ssu_bone_cleaver_effect.nut`
  - `scripts/skills/effects/ssu_clarity_effect.nut`
  - `scripts/skills/effects/ssu_clarity_effect_permanent.nut`
  - `scripts/skills/effects/ssu_consecrated_effect.nut`
  - `scripts/skills/effects/ssu_distracted_effect.nut`
  - `scripts/skills/effects/ssu_dryad_forest_blessing_effect.nut`
  - `scripts/skills/effects/ssu_earth_hammer_effect.nut`
  - `scripts/skills/effects/ssu_fearsome_effect.nut`
  - `scripts/skills/effects/ssu_flaming_arrows_effect.nut`
  - `scripts/skills/effects/ssu_fob_effect.nut`
  - `scripts/skills/effects/ssu_freezing_arrows_effect.nut`
  - `scripts/skills/effects/ssu_houndmaster_effect.nut`
  - `scripts/skills/effects/ssu_ice_axe_effect.nut`
  - `scripts/skills/effects/ssu_meleeskill_effect.nut`
  - `scripts/skills/effects/ssu_necro_ghost_possessed_effect.nut`
  - `scripts/skills/effects/ssu_necro_lorekeeper_skull_spawn_effect.nut`
  - `scripts/skills/effects/ssu_obsidian_dagger_effect.nut`
  - `scripts/skills/effects/ssu_phantom_strike_effect.nut`
  - `scripts/skills/effects/ssu_player_levitate.nut`
  - `scripts/skills/effects/ssu_poisoned_arrows_effect.nut`
  - `scripts/skills/effects/ssu_rapidmarch_effect.nut`
  - `scripts/skills/effects/ssu_reachadvantage_effect.nut`
  - `scripts/skills/effects/ssu_smackdown_effect.nut`
  - `scripts/skills/effects/ssu_steps_guided_temp.nut`
  - `scripts/skills/effects/ssu_valor_effect.nut`
  - `scripts/skills/effects/ssu_whipped_effect.nut`
  - `scripts/skills/effects_world/ssu_oath_effect.nut`
  - `scripts/skills/injury_permanent/ssu_missing_head_injury.nut`
  - `scripts/skills/perks/perk_ssu_armor_mastery_cloth.nut`
  - `scripts/skills/perks/perk_ssu_armor_mastery_light.nut`
  - `scripts/skills/perks/perk_ssu_armor_mastery_medium.nut`
  - `scripts/skills/perks/perk_ssu_battlerhaposdy.nut`
  - `scripts/skills/perks/perk_ssu_blockmaster.nut`
  - `scripts/skills/perks/perk_ssu_blocknormal.nut`
  - `scripts/skills/perks/perk_ssu_blockskilled.nut`
  - `scripts/skills/perks/perk_ssu_discipline.nut`
  - `scripts/skills/perks/perk_ssu_hitpoints.nut`
  - `scripts/skills/perks/perk_ssu_honorheritage.nut`
  - `scripts/skills/perks/perk_ssu_initiative.nut`
  - `scripts/skills/perks/perk_ssu_ironsideweak.nut`
  - `scripts/skills/perks/perk_ssu_necro_ghost_soul_eater.nut`
  - `scripts/skills/perks/perk_ssu_necro_zombie_feasting.nut`
  - `scripts/skills/perks/perk_ssu_reachadvantage.nut`
  - `scripts/skills/perks/perk_ssu_signaturemove.nut`
  - `scripts/skills/perks/perk_ssu_tic.nut`
  - `scripts/skills/perks/perk_ssu_trumpcard.nut`
  - `scripts/skills/racial/ssu_direwolf_player_racial.nut`
  - `scripts/skills/racial/ssu_necro_fallen_hero_racial.nut`
  - `scripts/skills/racial/ssu_necro_ghastly_touch_racial.nut`
  - `scripts/skills/traits/ssu_dryad_thorns_trait.nut`

- Removed the firefield override, Legends no longer has that function and it stopped the file from loading. The fire override takes the killer argument that Legends swapped to
  - `mod_sellswords/hooks/config/tactical_entity_common.nut`

- Both hooked functions gained an argument in Legends
  - `mod_sellswords/hooks/skills/perks/perk_duelist.nut`
  - `mod_sellswords/hooks/factions/actions/build_unique_locations_action.nut`

- The food and flask blueprint costs are now set in the blueprint config
  - `mod_sellswords/hooks/hook_food_blueprints.nut` (deleted)
  - `mod_sellswords/hooks/hook_utilities_blueprints.nut` (deleted)
  - `mod_sellswords/hooks/config/blueprints.nut`

- Removed IsLowerVanity from the SSU helmet layers
  - `scripts/items/legend_helmets/helm/ssu_adorned_closed_flat_top_with_mail.nut`
  - `scripts/items/legend_helmets/helm/ssu_adorned_full_helm.nut`
  - `scripts/items/legend_helmets/helm/ssu_death_knight_great_helm.nut`
  - `scripts/items/legend_helmets/helm/ssu_death_knight_great_helm_02.nut`
  - `scripts/items/legend_helmets/helm/ssu_dryad_helm_archer.nut`
  - `scripts/items/legend_helmets/helm/ssu_dryad_helm_shaman.nut`
  - `scripts/items/legend_helmets/helm/ssu_dryad_helm_tamer.nut`
  - `scripts/items/legend_helmets/helm/ssu_dryad_helm_warrior.nut`
  - `scripts/items/legend_helmets/helm/ssu_emperors_countenance.nut`
  - `scripts/items/legend_helmets/helm/ssu_helmet_orc_bear_head_helm.nut`
  - `scripts/items/legend_helmets/helm/ssu_helmet_orc_bone_helm.nut`
  - `scripts/items/legend_helmets/helm/ssu_helmet_orc_faceplate_helm.nut`
  - `scripts/items/legend_helmets/helm/ssu_helmet_orc_packleader_heavy_helm.nut`
  - `scripts/items/legend_helmets/helm/ssu_helmet_orc_packleader_medium_helm.nut`
  - `scripts/items/legend_helmets/helm/ssu_ijirok_helmet.nut`
  - `scripts/items/legend_helmets/helm/ssu_knightly_fullhelm.nut`
  - `scripts/items/legend_helmets/helm/ssu_lindwurm_helmet.nut`
  - `scripts/items/legend_helmets/helm/ssu_named_conic_helmet.nut`
  - `scripts/items/legend_helmets/helm/ssu_named_lindwurm_helmet.nut`
  - `scripts/items/legend_helmets/helm/ssu_named_nordic_helmet.nut`
  - `scripts/items/legend_helmets/helm/ssu_named_red_and_gold_band_helmet.nut`
  - `scripts/items/legend_helmets/helm/ssu_named_steppe_helmet_with_mail.nut`
  - `scripts/items/legend_helmets/top/ssu_helmet_ancient_beard_mask.nut`
  - `scripts/items/legend_helmets/top/ssu_helmet_ancient_mask.nut`
  - `scripts/items/legend_helmets/top/ssu_helmet_barbarian_berserker.nut`
  - `scripts/items/legend_helmets/top/ssu_named_mask.nut`
  - `scripts/items/legend_helmets/vanity/ssu_adorned_closed_flat_top_with_mail_vanity.nut`
  - `scripts/items/legend_helmets/vanity/ssu_adorned_heavy_vanity.nut`
  - `scripts/items/legend_helmets/vanity/ssu_death_knight_vanity.nut`
  - `scripts/items/legend_helmets/vanity/ssu_dryad_mask.nut`
  - `scripts/items/legend_helmets/vanity/ssu_hyena_helm.nut`
  - `scripts/items/legend_helmets/vanity/ssu_southern_wrap_vanity.nut`

- Barter is now Haggle and Hunting is now Cooking, matching the Legends names. Removed recruit level scaling and its hiring cost formula cause Legends dropped it
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_archer_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_avatar_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_tamer_background.nut`
  - `scripts/skills/backgrounds/ssu_necro_banshee.nut`
  - `scripts/skills/backgrounds/ssu_necro_ghost.nut`
  - `scripts/skills/backgrounds/ssu_necro_skeledog.nut`
  - `scripts/skills/backgrounds/ssu_necro_zombie.nut`

- Removed the donkey terrain modifiers, the ones in the Legends modifier table are used
  - `mod_sellswords/hooks/skills/backgrounds/legend_donkey_background.nut`

- Legends removed the BleedKiller and DistanceScaling settings and always applies both now
  - `mod_sellswords/hooks/config/tactical_entity_common.nut`
  - `mod_sellswords/hooks/factions/actions/send_bandit_ambushers_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_beast_roamers_action.nut`

- Changed getBarterMult to getHaggleMult, matching Legends
  - `mod_sellswords/hooks/contracts/contracts/deliver_item_contract.nut`
  - `mod_sellswords/hooks/contracts/contracts/legend_deliver_money_contract.nut`

- Changed timeBetweenSpawnsPerSettlement to getTimeBetweenSpawns()
  - `mod_sellswords/hooks/factions/actions/send_bandit_ambushers_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_barbarian_ambushers_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_undead_ambushers_action.nut`

- Changed getAttacker to getEffectOwner, matching the Legends name. Fixed Resilient not reducing spider poison damage, the 25% reduction was calculated but never applied
  - `mod_sellswords/hooks/skills/effects/legend_redback_spider_poison_effect.nut`
  - `mod_sellswords/hooks/skills/effects/spider_poison_effect.nut`

- Added the missing IsOrcWeapon variable
  - `mod_sellswords/hooks/skills/actives/chop.nut`

- A missed net now uses the Legends net ammo and drop functions, the old owner and net tile functions no longer exist. onAfterUpdate now calls the Legends version first so spent nets are hidden, then applies the Net Repair cost
  - `mod_sellswords/hooks/skills/actives/throw_net.nut`

- Legends now rolls named armour and helmet layers from a Potential table, so the SSU named layers define one with their old ranges and no longer need their own randomizeValues
  - `scripts/items/legend_armor/chain/ssu_armor_hauberk_sleevless_named.nut`
  - `scripts/items/legend_armor/plate/ssu_named_heraldic_mail.nut`
  - `scripts/items/legend_armor/plate/ssu_named_lindwurm_armor.nut`
  - `scripts/items/legend_armor/plate/ssu_named_noble_mail_armor.nut`
  - `scripts/items/legend_armor/plate/ssu_named_plated_mail_hauberk.nut`
  - `scripts/items/legend_armor/plate/ssu_named_sellswords_armor.nut`
  - `scripts/items/legend_helmets/helm/ssu_named_conic_helmet.nut`
  - `scripts/items/legend_helmets/helm/ssu_named_lindwurm_helmet.nut`
  - `scripts/items/legend_helmets/helm/ssu_named_nordic_helmet.nut`
  - `scripts/items/legend_helmets/helm/ssu_named_red_and_gold_band_helmet.nut`
  - `scripts/items/legend_helmets/helm/ssu_named_steppe_helmet_with_mail.nut`
  - `scripts/items/legend_helmets/top/ssu_named_mask.nut`

- Changed pickArmor, pickHelmet, pickItem, pickOutfit and convNameToList from ::Const.World.Common to ::Legends.Items (I don't want to redo it for Legends 19.6)
  - `mod_sellswords/hooks/contracts/contracts/defend_holy_site_contract.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/bandit_leader.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/bandit_marauder.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/bandit_raider.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/bandit_raider_low.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_mummy_heavy.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_behemoth.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_robber_baron.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_berserker.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_warlord.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_warrior.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_warrior_low.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_young.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_champion.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_chosen.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/desert_devil.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/executioner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/gladiator.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/gunner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/hedge_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_noble_fencer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_noble_halberdier.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_noble_slinger.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_farmhand.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_miner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_monk.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_poacher.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_witchhunter.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_woodsman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/master_archer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/militia_veteran.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_arbalester.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_billman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_footman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_greatsword.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_sergeant.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/nomad_cutthroat.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/nomad_leader.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/nomad_outlaw.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/oathbringer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/officer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/swordmaster.nut`
  - `mod_sellswords/hooks/entity/world/locations/legendary/black_monolith_location.nut`
  - `mod_sellswords/hooks/entity/world/locations/legendary/unique_goblin_city_location.nut`
  - `mod_sellswords/hooks/events/events/dlc4/location/tundra_elk_destroyed_event.nut`
  - `mod_sellswords/hooks/events/events/dlc8/lindwurm_slayer_event.nut`
  - `mod_sellswords/hooks/events/events/dlc8/oathbreaker_event.nut`
  - `mod_sellswords/hooks/factions/actions/send_caravan_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_supplies_action.nut`
  - `mod_sellswords/hooks/scenarios/world/cultists_scenario.nut`
  - `mod_sellswords/hooks/scenarios/world/legends_noble_scenario.nut`
  - `mod_sellswords/hooks/skills/backgrounds/companion_1h_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/companion_1h_southern_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/companion_2h_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/companion_2h_southern_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/companion_ranged_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/companion_ranged_southern_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_husk_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/miner_background.nut`
  - `scripts/contracts/contracts/ssu_explore_treasures_contract.nut`
  - `scripts/entity/tactical/enemies/ssu_conqueror.nut`
  - `scripts/entity/tactical/enemies/ssu_deathknight.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_enemy_archer.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_enemy_boss.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_enemy_grunt.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_enemy_shaman.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_enemy_tamer.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_enemy_warrior.nut`
  - `scripts/entity/tactical/enemies/ssu_fallenbetrayer.nut`
  - `scripts/entity/tactical/enemies/ssu_goblin_rider00.nut`
  - `scripts/entity/tactical/enemies/ssu_goblin_rider01.nut`
  - `scripts/entity/tactical/enemies/ssu_goblin_rider02.nut`
  - `scripts/entity/tactical/enemies/ssu_goblin_rider03.nut`
  - `scripts/entity/tactical/enemies/ssu_goblin_rider04.nut`
  - `scripts/entity/tactical/enemies/ssu_goblinwarrior.nut`
  - `scripts/entity/tactical/enemies/ssu_necromancer.nut`
  - `scripts/entity/tactical/enemies/ssu_orc_grunt.nut`
  - `scripts/entity/tactical/enemies/ssu_orc_packleader.nut`
  - `scripts/entity/tactical/enemies/ssu_orc_pillager.nut`
  - `scripts/entity/tactical/enemies/ssu_orc_vanguard.nut`
  - `scripts/entity/tactical/enemies/ssu_skeleton.nut`
  - `scripts/entity/tactical/enemies/ssu_skeleton_pol.nut`
  - `scripts/entity/tactical/enemies/ssu_zombie_arbalester.nut`
  - `scripts/entity/tactical/enemies/ssu_zombie_billman.nut`
  - `scripts/entity/tactical/enemies/ssu_zombie_footman.nut`
  - `scripts/entity/tactical/enemies/ssu_zombie_zweihander.nut`
  - `scripts/entity/tactical/enemies/ssu_zombieswordmaster.nut`
  - `scripts/entity/tactical/humans/ssu_abjectfighter.nut`
  - `scripts/entity/tactical/humans/ssu_abjectgladiator.nut`
  - `scripts/entity/tactical/humans/ssu_abjectgladiator02.nut`
  - `scripts/entity/tactical/humans/ssu_arbalester_guest.nut`
  - `scripts/entity/tactical/humans/ssu_bandit_arbalester.nut`
  - `scripts/entity/tactical/humans/ssu_bandit_billman.nut`
  - `scripts/entity/tactical/humans/ssu_bandit_footman.nut`
  - `scripts/entity/tactical/humans/ssu_bandit_sergeant.nut`
  - `scripts/entity/tactical/humans/ssu_bandit_zweihander.nut`
  - `scripts/entity/tactical/humans/ssu_banditleaderwolf.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_arbalester.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_billman.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_championhigh.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_footman.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_king.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_sergeant.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_zerker_high.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_zerker_low.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_zweihander.nut`
  - `scripts/entity/tactical/humans/ssu_barbblacksmith.nut`
  - `scripts/entity/tactical/humans/ssu_barbhunter.nut`
  - `scripts/entity/tactical/humans/ssu_baron.nut`
  - `scripts/entity/tactical/humans/ssu_baron02.nut`
  - `scripts/entity/tactical/humans/ssu_billman_guest.nut`
  - `scripts/entity/tactical/humans/ssu_conscript.nut`
  - `scripts/entity/tactical/humans/ssu_desperado.nut`
  - `scripts/entity/tactical/humans/ssu_desperado_high.nut`
  - `scripts/entity/tactical/humans/ssu_desperado_low.nut`
  - `scripts/entity/tactical/humans/ssu_desperado_weak.nut`
  - `scripts/entity/tactical/humans/ssu_footman_guest.nut`
  - `scripts/entity/tactical/humans/ssu_guardsman.nut`
  - `scripts/entity/tactical/humans/ssu_guardsman_pol.nut`
  - `scripts/entity/tactical/humans/ssu_hashshashin.nut`
  - `scripts/entity/tactical/humans/ssu_hashshashin_high.nut`
  - `scripts/entity/tactical/humans/ssu_hashshashin_low.nut`
  - `scripts/entity/tactical/humans/ssu_hedge_knight.nut`
  - `scripts/entity/tactical/humans/ssu_honoraryknight.nut`
  - `scripts/entity/tactical/humans/ssu_immortal.nut`
  - `scripts/entity/tactical/humans/ssu_infantry.nut`
  - `scripts/entity/tactical/humans/ssu_knight.nut`
  - `scripts/entity/tactical/humans/ssu_knight_guest.nut`
  - `scripts/entity/tactical/humans/ssu_knightcommander.nut`
  - `scripts/entity/tactical/humans/ssu_lindwurm_slayer.nut`
  - `scripts/entity/tactical/humans/ssu_manhunter.nut`
  - `scripts/entity/tactical/humans/ssu_mercenary.nut`
  - `scripts/entity/tactical/humans/ssu_nomad_arbalester.nut`
  - `scripts/entity/tactical/humans/ssu_nomad_billman.nut`
  - `scripts/entity/tactical/humans/ssu_nomad_footman.nut`
  - `scripts/entity/tactical/humans/ssu_nomad_scavenger.nut`
  - `scripts/entity/tactical/humans/ssu_nomad_sergeant.nut`
  - `scripts/entity/tactical/humans/ssu_nomad_zweihander.nut`
  - `scripts/entity/tactical/humans/ssu_oathbringer.nut`
  - `scripts/entity/tactical/humans/ssu_outlander.nut`
  - `scripts/entity/tactical/humans/ssu_paladin_guest.nut`
  - `scripts/entity/tactical/humans/ssu_peasantblacksmith.nut`
  - `scripts/entity/tactical/humans/ssu_peasantbutcher.nut`
  - `scripts/entity/tactical/humans/ssu_peasantgravedigger.nut`
  - `scripts/entity/tactical/humans/ssu_peasantherbalist.nut`
  - `scripts/entity/tactical/humans/ssu_peasantjuggler.nut`
  - `scripts/entity/tactical/humans/ssu_peasantkiller.nut`
  - `scripts/entity/tactical/humans/ssu_peasantminstrel.nut`
  - `scripts/entity/tactical/humans/ssu_retiredsoldier.nut`
  - `scripts/entity/tactical/humans/ssu_retiredsoldierpol.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_banner.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_elite.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_lieutenant.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_polearm.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_ranger.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_sergeant.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_tank.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran_polearm.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran_ranger.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran_tank.nut`
  - `scripts/entity/tactical/humans/ssu_sergeant_guest.nut`
  - `scripts/entity/tactical/humans/ssu_slaveowner.nut`
  - `scripts/entity/tactical/humans/ssu_slayer.nut`
  - `scripts/entity/tactical/humans/ssu_solemner.nut`
  - `scripts/entity/tactical/humans/ssu_squire.nut`
  - `scripts/entity/tactical/humans/ssu_squire_fencer.nut`
  - `scripts/entity/tactical/humans/ssu_squire_guest.nut`
  - `scripts/entity/tactical/humans/ssu_squire_low.nut`
  - `scripts/entity/tactical/humans/ssu_squire_normal.nut`
  - `scripts/entity/tactical/humans/ssu_standard_bearer_guest.nut`
  - `scripts/entity/tactical/humans/ssu_warden.nut`
  - `scripts/entity/tactical/humans/ssu_zweihander_guest.nut`
  - `scripts/entity/tactical/ssu_necro_skeleton_high.nut`
  - `scripts/entity/tactical/ssu_necro_skeleton_low.nut`
  - `scripts/entity/tactical/ssu_necro_skeleton_med.nut`
  - `scripts/entity/world/locations/ssu_ss_camp_location.nut`
  - `scripts/events/events/dlc6/location/ssu_necro_sunken_library_event.nut`
  - `scripts/skills/backgrounds/ssu_dryad_archer_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_avatar_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_grunt_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_shaman_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_tamer_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_warrior_background.nut`
  - `scripts/skills/backgrounds/ssu_necro_ancient_auxiliary.nut`
  - `scripts/skills/backgrounds/ssu_necro_ancient_honour_guard.nut`
  - `scripts/skills/backgrounds/ssu_necro_ancient_legionary.nut`
  - `scripts/skills/backgrounds/ssu_necro_embalmbed_priest.nut`
  - `scripts/skills/backgrounds/ssu_necro_embalmbed_slave.nut`
  - `scripts/skills/backgrounds/ssu_necro_embalmbed_soldier.nut`
  - `scripts/skills/backgrounds/ssu_necro_fallen_hero.nut`
  - `scripts/skills/backgrounds/ssu_necro_lorekeeper.nut`
  - `scripts/skills/backgrounds/ssu_necro_zombie.nut`
  - `scripts/skills/backgrounds/ssu_sellsword_background.nut`

- The four SSU legendary locations are now entries in the Legends legendary locations table and Legends builds them. Fixed the locations being built twice, the old hook ran again every time Legends retried a location it could not place
  - `mod_sellswords/config/ssu_legendary_locations.nut` (new)
  - `mod_sellswords/hooks/factions/actions/build_unique_locations_action.nut`

- Changed figure_player_noble to figure_player_legends_noble and figure_player_assassin to figure_player_legends_assassin, matching the Legends sprite names
  - `mod_sellswords/config/ssu_z_spawnlist_units.nut`
  - `mod_sellswords/hooks/contracts/contracts/privateering_contract.nut`
  - `mod_sellswords/hooks/factions/actions/patrol_roads_action.nut`

- Removed Efficient Packing, Tools Drawers and Skillful Stacking from the donkey perk tree, Legends turned them into professions
  - `mod_sellswords/hooks/skills/backgrounds/legend_donkey_background.nut`

- Changed LegendEntice to LegendManipulative, the Legends perk that now gives Entice
  - `scripts/entity/tactical/humans/ssu_peasantminstrel.nut`

- Fixed the demon hound throwing an error every time it was hit, the old full copy of onDamageReceived was missing the new Legends fog effect. The hook now only filters the teleport tiles and Legends does the rest
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_demon_hound.nut`

- Legends turned Net Repair into a profession, removed every use of the perk. Beast Hunter and Guild Master now get Net Mastery as their background perk. The better net hit roll and the 3 AP Portable Net moved from Net Repair to Net Mastery. Removed the 3 AP Throw Net hook, Legends Net Mastery now lowers the AP cost by 1 itself. Net Mastery description now lists the AP cost and Melee Defense it gained in Legends, Net Casting no longer mentions the free bag swap Legends removed
  - `mod_sellswords/strings.nut`
  - `mod_sellswords/config/ssu_z_background_perks.nut`
  - `mod_sellswords/hooks/config/strings.nut`
  - `mod_sellswords/hooks/skills/actives/throw_net.nut`
  - `scripts/skills/actives/ssu_throw_net_free.nut`

- Removed every onGetHitFactors and its strings, Legends no longer shows hit factors and removed the function from its own skills
  - `mod_sellswords/hooks/skills/actives/lunge_skill.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/disarm_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_choke_skill.nut`
  - `mod_sellswords/hooks/skills/actives/puncture.nut`
  - `scripts/skills/perks/perk_ssu_ravager.nut`
  - `mod_sellswords/strings.nut`

- Updated the Breditor hooks (Needs the updated Breditor)
  - `ui/mods/mod_ssu_breditor_add_on.js` (deleted)
  - `mod_sellswords/load.nut`
  - `mod_sellswords/hooks_breditor/scripts/ssu_breditor_patch.nut`

- The hook only set the perk name and description from strings, the name string no longer exists and Legends sets both from the perk def
  - `mod_sellswords/hooks/skills/perks/perk_legend_throw_sand.nut` (deleted)

- Legends renamed siphon_circle to legend_draining_touch and daze_square to legend_stupefy, updated the icon paths. The forest blessing effect pointed at an icon that does not exist, it now uses the forest blessing perk icon
  - `mod_sellswords/config/ssu_necro_perk_defs.nut`
  - `scripts/skills/perks/perk_ssu_necro_ghost_soul_eater.nut`
  - `scripts/skills/actives/ssu_overwhelm_attack.nut`
  - `scripts/skills/effects/ssu_dryad_forest_blessing_effect.nut`

- Dual wielders now hold both weapons out side by side, moved forward and tilted down like the SSU twin weapons
  - `mod_sellswords/config/ssu_dual_wield.nut` (new)
  - `mod_sellswords/hooks/entity/tactical/actor.nut`

- Swapped the Strength in Numbers perk to Backstabber (this was a Legends change)
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_warlord.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/wolf.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_noble_halberdier.nut`
  - `scripts/entity/tactical/enemies/ssu_deathknight.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_wolf.nut`
  - `scripts/entity/tactical/enemies/ssu_fallenbetrayer.nut`
  - `scripts/entity/tactical/enemies/ssu_goblin_rider00.nut`
  - `scripts/entity/tactical/enemies/ssu_goblin_rider01.nut`
  - `scripts/entity/tactical/enemies/ssu_goblin_rider02.nut`
  - `scripts/entity/tactical/enemies/ssu_goblin_rider03.nut`
  - `scripts/entity/tactical/enemies/ssu_goblin_rider04.nut`
  - `scripts/entity/tactical/enemies/ssu_goblinwarrior.nut`
  - `scripts/entity/tactical/enemies/ssu_orc_vanguard.nut`
  - `scripts/entity/tactical/enemies/ssu_skeleton.nut`
  - `scripts/entity/tactical/enemies/ssu_skeleton_pol.nut`
  - `scripts/entity/tactical/enemies/ssu_zombie_arbalester.nut`
  - `scripts/entity/tactical/enemies/ssu_zombie_billman.nut`
  - `scripts/entity/tactical/enemies/ssu_zombie_footman.nut`
  - `scripts/entity/tactical/enemies/ssu_zombie_zweihander.nut`
  - `scripts/entity/tactical/enemies/ssu_zombieswordmaster.nut`
  - `scripts/entity/tactical/humans/ssu_banditleaderwolf.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_championhigh.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_zerker_high.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_zerker_low.nut`
  - `scripts/entity/tactical/humans/ssu_barbblacksmith.nut`
  - `scripts/entity/tactical/humans/ssu_desperado.nut`
  - `scripts/entity/tactical/humans/ssu_desperado_high.nut`
  - `scripts/entity/tactical/humans/ssu_desperado_low.nut`
  - `scripts/entity/tactical/humans/ssu_desperado_weak.nut`
  - `scripts/entity/tactical/humans/ssu_guardsman.nut`
  - `scripts/entity/tactical/humans/ssu_guardsman_pol.nut`
  - `scripts/entity/tactical/humans/ssu_immortal.nut`
  - `scripts/entity/tactical/humans/ssu_lindwurm_slayer.nut`
  - `scripts/entity/tactical/humans/ssu_nomad_scavenger.nut`
  - `scripts/entity/tactical/humans/ssu_outlander.nut`
  - `scripts/entity/tactical/humans/ssu_retiredsoldier.nut`
  - `scripts/entity/tactical/humans/ssu_retiredsoldierpol.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_banner.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_elite.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_lieutenant.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_polearm.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_sergeant.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_tank.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran_polearm.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran_tank.nut`
  - `scripts/entity/tactical/humans/ssu_slaveowner.nut`
  - `scripts/entity/tactical/humans/ssu_slayer.nut`
  - `scripts/entity/tactical/humans/ssu_squire.nut`
  - `scripts/entity/tactical/humans/ssu_squire_fencer.nut`
  - `scripts/entity/tactical/humans/ssu_squire_guest.nut`
  - `scripts/entity/tactical/humans/ssu_squire_low.nut`
  - `scripts/entity/tactical/humans/ssu_squire_normal.nut`

- Legends removed the gnarled staff
  - `mod_sellswords/hooks/items/weapons/legend_staff_gnarled.nut` (deleted)

- Fixed the icon path of the berserker roar effect
  - `scripts/skills/effects/ssu_berserker_roar_effect.nut`

- Fixed the error in the tooltip of every named weapon cause of my old hook
  - `mod_sellswords/hooks/items/weapons/named/named_weapon.nut`

- Removed the Raider Axe (yoinked again)
  - `scripts/items/weapons/greenskins/ssu_goblin_axe.nut` (deleted)
  - `mod_sellswords/strings.nut`
  - `scripts/entity/tactical/enemies/ssu_goblinwarrior.nut`

- Removed every twin weapon and their skills, the units that had one now hold two one-handed weapons with the Legends dual wield system. Twinned Crude Axes and Twinned Barbarian Axes are now two Crude Axes, Fiery War Axes are two of the new one-handed Fiery War Axe (ssu_war_axe), both twinned cleavers are two Blunt Cleavers. The named twin weapons are gone, the Barbarian Champion (high) that only had those now picks two Fiery War Axes or two Blunt Cleavers. New HookHelper.equipWeapon gives a unit its weapon, the weapons listed in ::Mod_Sellswords.DualWield.Paired get a second one for the off hand. Fixed the bloodied sprite of ssu_icon_wildmen_089 having the same name as the clean one, so it was never used
  - `scripts/items/weapons/barbarians/ssu_twinaxes_t1.nut` (deleted)
  - `scripts/items/weapons/barbarians/ssu_twinaxes_t2.nut` (deleted)
  - `scripts/items/weapons/barbarians/ssu_twinaxes_t3.nut` (deleted)
  - `scripts/items/weapons/barbarians/ssu_twincleavers_t1.nut` (deleted)
  - `scripts/items/weapons/barbarians/ssu_twincleavers_t2.nut` (deleted)
  - `scripts/items/weapons/named/ssu_named_twinaxes.nut` (deleted)
  - `scripts/items/weapons/named/ssu_named_twincleavers.nut` (deleted)
  - `scripts/skills/actives/ssu_twinaxes_1.nut` (deleted)
  - `scripts/skills/actives/ssu_twinaxes_2.nut` (deleted)
  - `scripts/skills/actives/ssu_twincleavers_1.nut` (deleted)
  - `scripts/skills/actives/ssu_twincleavers_2.nut` (deleted)
  - `scripts/items/weapons/barbarians/ssu_war_axe.nut` (new)
  - `gfx/ui/items/weapons/melee/ssu_war_axe.png` (new)
  - `gfx/ui/items/weapons/melee/ssu_war_axe_70x70.png` (new)
  - `gfx/ui/items/weapons/melee/ssu_berserker_twinaxes.png` (deleted)
  - `gfx/ui/items/weapons/melee/ssu_berserker_twinaxes_70.png` (deleted)
  - `gfx/ui/items/weapons/melee/ssu_berserker_twinaxes_02.png` (deleted)
  - `gfx/ui/items/weapons/melee/ssu_berserker_twinaxes_02_70.png` (deleted)
  - `gfx/ui/items/weapons/melee/ssu_berserker_twinaxes_03.png` (deleted)
  - `gfx/ui/items/weapons/melee/ssu_berserker_twinaxes_03_70.png` (deleted)
  - `gfx/ui/items/weapons/melee/ssu_berserker_twincleavers.png` (deleted)
  - `gfx/ui/items/weapons/melee/ssu_berserker_twincleavers_70.png` (deleted)
  - `gfx/ui/items/weapons/melee/ssu_berserker_twincleavers_02.png` (deleted)
  - `gfx/ui/items/weapons/melee/ssu_berserker_twincleavers_02_70.png` (deleted)
  - `gfx/ui/items/weapons/melee/ssu_double_axe_01.png` (deleted)
  - `gfx/ui/items/weapons/melee/ssu_double_axe_01_70.png` (deleted)
  - `gfx/ui/items/weapons/melee/ssu_double_cleaver_01.png` (deleted)
  - `gfx/ui/items/weapons/melee/ssu_double_cleaver_01_70.png` (deleted)
  - `brushes/ssu_weapons.brush`
  - `gfx/ssu_weapons.png`
  - `mod_sellswords/config/ssu_dual_wield.nut`
  - `mod_sellswords/hook_helper.nut`
  - `mod_sellswords/strings.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_attack_default.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_attack_swing.nut`
  - `mod_sellswords/hooks/entity/tactical/actor.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_champion.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_chosen.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_championhigh.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_king.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_zerker_high.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_zerker_low.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword.nut`

- The Bloodfang Twinblades are now two one-handed blades that are rewarded together. A single blade is a normal cleaver with Cleave and Decapitate, it never gets the red lightning or the bloodied bonus. With one blade in each hand they unite, which swaps the skills to Rend Flesh, Mince and Swing and brings back the healing, the bloodied bonus and the red lightning sprite. The united skills are left out of the Legends follow-up attack and off hand penalty, and Double Swing is hidden while united. Fixed the bloodied bonus being active all the time, and the bloodied sprite never showing, because of an assignment in the check
  - `scripts/items/weapons/special/ssu_legendary_cleaver.nut`
  - `scripts/skills/effects/ssu_bone_cleaver_effect.nut`
  - `mod_sellswords/hooks/events/events/legends/legend_mummy_enter_event.nut`
  - `mod_sellswords/hooks/skills/actives/legend_double_swing_skill.nut` (new)
  - `mod_sellswords/hooks/skills/effects/legend_dual_wielding_effect.nut` (new)
  - `mod_sellswords/strings.nut`
  - `gfx/ui/items/weapons/melee/ssu_bone_cleaver.png`
  - `gfx/ui/items/weapons/melee/ssu_bone_cleaver_70x70.png`
  - `brushes/ssu_weapons.brush`
  - `gfx/ssu_weapons.png`

- Cleaned up and sharpened every SSU weapon inventory icon, large and small, so they sit closer to the remade Legends weapon icons
  - `gfx/ui/items/weapons/melee/ssu_bone_cleaver.png`
  - `gfx/ui/items/weapons/melee/ssu_bone_cleaver_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_bone_staff_70x140.png`
  - `gfx/ui/items/weapons/melee/ssu_bone_staff_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_dryad_cleaver.png`
  - `gfx/ui/items/weapons/melee/ssu_dryad_cleaver_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_dryad_flail.png`
  - `gfx/ui/items/weapons/melee/ssu_dryad_flail_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_dryad_spear.png`
  - `gfx/ui/items/weapons/melee/ssu_dryad_spear_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_dryad_staff.png`
  - `gfx/ui/items/weapons/melee/ssu_dryad_staff_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_earth_hammer.png`
  - `gfx/ui/items/weapons/melee/ssu_earth_hammer_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_fan_axe_01.png`
  - `gfx/ui/items/weapons/melee/ssu_fan_axe_01_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_ghost_spear.png`
  - `gfx/ui/items/weapons/melee/ssu_ghost_spear_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_goedendag_03.png`
  - `gfx/ui/items/weapons/melee/ssu_goedendag_03_70.png`
  - `gfx/ui/items/weapons/melee/ssu_ice_axe.png`
  - `gfx/ui/items/weapons/melee/ssu_ice_axe_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_kreigsmesser.png`
  - `gfx/ui/items/weapons/melee/ssu_kreigsmesser_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_legend_flail_ranged_03.png`
  - `gfx/ui/items/weapons/melee/ssu_legend_flail_ranged_03_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_legend_katar_02.png`
  - `gfx/ui/items/weapons/melee/ssu_legend_katar_02_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_lightning_sword.png`
  - `gfx/ui/items/weapons/melee/ssu_lightning_sword_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_longaxe_03.png`
  - `gfx/ui/items/weapons/melee/ssu_longaxe_03_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_named_orc_1h_sword.png`
  - `gfx/ui/items/weapons/melee/ssu_named_orc_1h_sword_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_named_orc_cleaver_2h.png`
  - `gfx/ui/items/weapons/melee/ssu_named_orc_cleaver_2h_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_named_orc_hammer_2h.png`
  - `gfx/ui/items/weapons/melee/ssu_named_orc_hammer_2h_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_named_spontoon_01.png`
  - `gfx/ui/items/weapons/melee/ssu_named_spontoon_01_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_named_spontoon_02.png`
  - `gfx/ui/items/weapons/melee/ssu_named_spontoon_02_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_orc_axe_named_04.png`
  - `gfx/ui/items/weapons/melee/ssu_orc_axe_named_04_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_orc_hammer_2h_low.png`
  - `gfx/ui/items/weapons/melee/ssu_orc_hammer_2h_low_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_orc_mace.png`
  - `gfx/ui/items/weapons/melee/ssu_orc_mace_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_orc_named_mace_2h.png`
  - `gfx/ui/items/weapons/melee/ssu_orc_named_mace_2h_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_orc_spear.png`
  - `gfx/ui/items/weapons/melee/ssu_orc_spear_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_orc_sword.png`
  - `gfx/ui/items/weapons/melee/ssu_orc_sword_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_polehammer_03.png`
  - `gfx/ui/items/weapons/melee/ssu_polehammer_03_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_polemace_03.png`
  - `gfx/ui/items/weapons/melee/ssu_polemace_03_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_spontoon_01.png`
  - `gfx/ui/items/weapons/melee/ssu_spontoon_01_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_spontoon_02.png`
  - `gfx/ui/items/weapons/melee/ssu_spontoon_02_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_spontoon_03.png`
  - `gfx/ui/items/weapons/melee/ssu_spontoon_03_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_staff_01.png`
  - `gfx/ui/items/weapons/melee/ssu_staff_01_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_swordlance_03.png`
  - `gfx/ui/items/weapons/melee/ssu_swordlance_03_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_two_handed_miners_pick.png`
  - `gfx/ui/items/weapons/melee/ssu_two_handed_miners_pick_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_war_axe.png`
  - `gfx/ui/items/weapons/melee/ssu_war_axe_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_wildmen_088.png`
  - `gfx/ui/items/weapons/melee/ssu_wildmen_088_70x70.png`
  - `gfx/ui/items/weapons/melee/ssu_wildmen_089.png`
  - `gfx/ui/items/weapons/melee/ssu_wildmen_089_70x70.png`
  - `gfx/ui/items/weapons/melee/wildmen_031.png`
  - `gfx/ui/items/weapons/melee/wildmen_031_70x70.png`
  - `gfx/ui/items/weapons/ranged/ssu_dryad_bow.png`
  - `gfx/ui/items/weapons/ranged/ssu_dryad_bow_70x70.png`
  - `gfx/ui/items/weapons/ranged/ssu_firelance.png`
  - `gfx/ui/items/weapons/ranged/ssu_firelance_70.png`

- Undead can no longer be given injuries
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_mummy_heavy.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_mummy_queen.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_vampire_lord.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/skeleton_boss.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/skeleton_heavy.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/skeleton_heavy_bodyguard.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/skeleton_heavy_polearm.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/vampire.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_betrayer.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_boss.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_knight.nut`
  - `mod_sellswords/hooks/hooks_enemies.nut`
  - `scripts/entity/tactical/enemies/ssu_conqueror.nut`
  - `scripts/entity/tactical/enemies/ssu_deathknight.nut`
  - `scripts/entity/tactical/enemies/ssu_fallenbetrayer.nut`
  - `scripts/entity/tactical/enemies/ssu_skeleton.nut`
  - `scripts/entity/tactical/enemies/ssu_skeleton_pol.nut`
  - `scripts/entity/tactical/enemies/ssu_zombieswordmaster.nut`
  - `scripts/entity/tactical/enemies/ssu_zombie_arbalester.nut`
  - `scripts/entity/tactical/enemies/ssu_zombie_billman.nut`
  - `scripts/entity/tactical/enemies/ssu_zombie_footman.nut`
  - `scripts/entity/tactical/enemies/ssu_zombie_zweihander.nut`
  - `scripts/skills/effects/ssu_consecrated_effect.nut`
  - `mod_sellswords/strings.nut`

- Fixed the Recover Lost Treasures contract failing to open when the prize was a named helmet or armour
  - `scripts/contracts/contracts/ssu_explore_treasures_contract.nut`

- Fixed dual wielded weapons looking wrong in the portraits on the world map
  - `mod_sellswords/config/ssu_dual_wield.nut`
  - `mod_sellswords/hooks/entity/tactical/actor.nut`

- Fixed the main hand weapon of a dual wielder spinning in circles for a whole battle (whoops)
  - `mod_sellswords/hooks/entity/tactical/actor.nut`

- Fixed a script error when the target of Throw Portable Net dies before the net lands on it (dualwield attack) The net sprites are set a moment after the throw, a target that is dead by then has no sprites left
  - `scripts/skills/actives/ssu_throw_net_free.nut`

- Fixed the Lorekeeper and Dryad origins having no figure on the world map
  - `scripts/scenarios/world/ssu_necro_lorekeeper_scenario.nut`
  - `scripts/scenarios/world/ssu_dryad_scenario.nut`
  - `brushes/ssu_necro_entities.brush`
  - `brushes/ssu_dryad_entities.brush`

- Fixed mummies of the player asking for head brushes that do not exist
  - `scripts/entity/tactical/ssu_necro_undead_player.nut`

- Fixed the missing mini icon and overlay of the mummy racial
  - `mod_sellswords/hooks/skills/racial/legend_mummy_racial.nut`

- Fixed overlays and mini icons that pointed at brushes which do not exist
  - `mod_sellswords/hooks/items/weapons/greenskins/legend_man_mangler.nut`
  - `mod_sellswords/hooks/items/weapons/named/legend_named_longsword.nut`
  - `scripts/items/weapons/named/ssu_named_orc_sword_2h.nut`
  - `scripts/skills/actives/ssu_overwhelm_attack.nut`
  - `scripts/skills/actives/ssu_necro_ghost_collect_fragment_skill.nut`
  - `scripts/skills/actives/ssu_charge.nut`
  - `scripts/skills/effects/ssu_consecrated_effect.nut`
  - `mod_sellswords/hooks/skills/effects/bleeding_effect.nut`

- Removed the overlay status_effect_0
  - `scripts/skills/racial/ssu_direwolf_player_racial.nut`

- Removed the wolfsbane_necklace trophy from the Nimble build
  - `scripts/entity/tactical/humans/ssu_sellswordveteran.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran_polearm.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran_tank.nut`

- Added the mod setting All Loot Drops, disabled by default. When enabled, everything killed in a battle drops its loot as if the player had killed it, no matter who made the kill
  - `scripts/!mods_preload/mod_sellswords.nut`
  - `mod_sellswords/hooks/items/item_container.nut` (new)
  - `mod_sellswords/hooks/entity/tactical/actor.nut`
  - `mod_sellswords/hooks/entity/tactical/legend_enraged_hyena.nut` (new)
  - `mod_sellswords/config/ssu_sequence_logic.nut`
  - `scripts/entity/tactical/enemies/ssu_orc_packleader.nut`
  - `scripts/entity/tactical/enemies/ssu_orc_warlock.nut`

- The SSU Sellsword background can now be hired in every settlement that can offer regular Sellswords
  - `mod_sellswords/hooks/scenarios/world/starting_scenario.nut` (new)
  - `mod_sellswords/hook_helper.nut`
  - `scripts/scenarios/world/ssu_sellswords_scenario.nut`
  - `scripts/scenarios/world/ssu_lone_wolf_easy_scenario.nut`

- The spawn lists no longer replace the party lists of Legends (it's a hook now)
  - `mod_sellswords/config/ssu_spawnlist_bandits.nut`
  - `mod_sellswords/config/ssu_spawnlist_barbarians.nut`
  - `mod_sellswords/config/ssu_spawnlist_goblins.nut`
  - `mod_sellswords/config/ssu_spawnlist_greenskin_invasion.nut`
  - `mod_sellswords/config/ssu_spawnlist_nobles.nut`
  - `mod_sellswords/config/ssu_spawnlist_nomads.nut`
  - `mod_sellswords/config/ssu_spawnlist_orc.nut`
  - `mod_sellswords/config/ssu_spawnlist_southern.nut`
  - `mod_sellswords/config/ssu_spawnlist_zombies.nut`
  - `mod_sellswords/config/ssu_z_spawnlist_enhanced_units.nut`
  - `mod_sellswords/hook_helper.nut`
  - `mod_sellswords/hooks/config/world_entity_common.nut`

- No longer replaces dynamicSelectTroop and buildDynamicTroopList of Legends (it's a hook now)
  - `mod_sellswords/hooks/config/world_entity_common.nut`

- No longer replaces ten units that Legends and vanilla define (it's a hook now)
  - `mod_sellswords/config/ssu_a_spawn_troops.nut`

- Clarity is back in the Calm tree
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`

- The duration is now reset when the effect is applied again while it is still active
  - `scripts/skills/effects/ssu_berserker_roar_effect.nut`
  - `scripts/skills/effects/ssu_smackdown_effect.nut`

- Unpredictible Attacker now tells the AI to wait for the follow-up through the new Legends function (you're welcome)
  - `scripts/skills/perks/perk_ssu_meleeskill.nut`

- Legends is removing the Enemy perk category
  - `scripts/skills/backgrounds/ssu_necro_ancient_honour_guard.nut`
  - `scripts/skills/backgrounds/ssu_necro_fallen_hero.nut`
  - `scripts/skills/backgrounds/ssu_sellsword_background.nut`

- Units that spawn with a weapon in each hand now also get the Ambidextrous perk
  - `mod_sellswords/hook_helper.nut`

- Legends already lowers the cost of Deathblow with the mastery of the weapon it is on
  - `mod_sellswords/hooks/skills/actives/deathblow_skill.nut` (deleted)

- Chain Lightning gets the extra tile of range that Magic Staff Mastery now gives to its spells in Legends
  - `mod_sellswords/hooks/skills/actives/legend_chain_lightning_skill.nut`

- The SSU Goblin Warrior now uses the Goblin Fiend icon
  - `mod_sellswords/config/ssu_a_global.nut`

- Bullseye now grants Mark Target with any weapon
  - `mod_sellswords/hooks/skills/perks/perk_bullseye.nut`

- The hyena fur, direwolf pelt, and unhold fur cloaks use the new script names Legends has for them
  - `mod_sellswords/config/ssu_armors.nut`
  - `mod_sellswords/config/ssu_armors_extra.nut`

- Parthian Shot no longer refunds the first tile after the move, the tile is free from the start through the Legends free move so the path preview lets you travel the extra tile. The free tile now also covers height and other movement penalties
  - `scripts/skills/perks/perk_ssu_parthianshot.nut`
  - `mod_sellswords/hooks/states/tactical_state.nut` (new)
  - `mod_sellswords/strings.nut`

- Parthian Shot works with any ranged weapon instead of only bows. Parthian Shot moved from row 5 to row 3 of the Bow tree
  - `scripts/skills/perks/perk_ssu_parthianshot.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_weapons.nut`
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`
  - `mod_sellswords/strings.nut`

- Each Sequence is now a single effect instead of a number of separate potion effects, and the effect gains more once the stronger Strain is taken. Taking the stronger Strain without the weaker one gives everything of both. Sequence potions show the same lines as the effect they give. Howl, Web and Grow Shield are no longer lost when a save is loaded, and the Demon Strain of the Alp Sequence grants Horrify as its tooltip said. Hostile humans with a Sequence drop the potion of their own Sequence instead of always the Orc one (whoops)
  - `scripts/skills/effects/ssu_sequence_effect.nut` (new)
  - `scripts/skills/effects/ssu_alp_sequence_effect.nut` (new)
  - `scripts/skills/effects/ssu_direwolf_sequence_effect.nut` (new)
  - `scripts/skills/effects/ssu_ghoul_sequence_effect.nut` (new)
  - `scripts/skills/effects/ssu_goblin_sequence_effect.nut` (new)
  - `scripts/skills/effects/ssu_orc_sequence_effect.nut` (new)
  - `scripts/skills/effects/ssu_schrat_sequence_effect.nut` (new)
  - `scripts/skills/effects/ssu_serpent_sequence_effect.nut` (new)
  - `scripts/skills/effects/ssu_spider_sequence_effect.nut` (new)
  - `scripts/skills/effects/ssu_unhold_sequence_effect.nut` (new)
  - `scripts/skills/effects/ssu_vampire_sequence_effect.nut` (new)
  - `scripts/skills/effects/ssu_wurm_sequence_effect.nut` (new)
  - `scripts/items/misc/anatomist/ssu_sequence_item.nut` (new)
  - `scripts/items/misc/anatomist/ssu_alp_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_demon_alp_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_direwolf_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_goblin_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_greenwood_schrat_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_lindwurm_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_nachzehrer_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_necro_necrosavant_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_necro_necrosavant_lord_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_orc_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_orc_warlord_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_redback_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_rock_unhold_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_schrat_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_serpent_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_skin_ghoul_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_stollwurm_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_unhold_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_webknecht_sequence_item.nut`
  - `scripts/items/misc/anatomist/ssu_white_direwolf_sequence_item.nut`
  - `mod_sellswords/config/ssu_sequence_logic.nut`
  - `scripts/skills/effects/ssu_player_levitate.nut` (deleted)
  - `scripts/skills/effects/ssu_redback_potion_effect.nut` (deleted)
  - `scripts/skills/racial/ssu_direwolf_player_racial.nut` (deleted)
  - `mod_sellswords/hooks/entity/tactical/player.nut`
  - `mod_sellswords/hooks/skills/actives/footwork.nut`
  - `mod_sellswords/hooks/skills/actives/legend_climb_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_evasion_skill.nut`
  - `mod_sellswords/hooks/skills/actives/rotation.nut`
  - `mod_sellswords/strings.nut`

- The anatomist potion effects no longer change with the Strain of a Sequence, as the Sequences no longer use them
  - `mod_sellswords/hooks/skills/effects/lindwurm_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/nachzehrer_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/necrosavant_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/orc_warrior_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/orc_young_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/schrat_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/serpent_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/unhold_potion_effect.nut`
  - `mod_sellswords/strings.nut`

- Added the Basilisk Sequence with the Drone and Sentry Strains, it raises the chance to hit the head and the damage of head hits. Added the Hyena Sequence with the Scavenger and Enraged Strains, it gives Initiative, cheaper movement and attacks that cause bleeding. The weaker Strains drop from Basilisk Drones and Hyenas and are sold by alchemists, the stronger ones drop from Basilisk Sentries and Enraged Hyenas
  - `scripts/skills/effects/ssu_basilisk_sequence_effect.nut` (new)
  - `scripts/skills/effects/ssu_hyena_sequence_effect.nut` (new)
  - `scripts/items/misc/anatomist/ssu_basilisk_sequence_item.nut` (new)
  - `scripts/items/misc/anatomist/ssu_basilisk_sentry_sequence_item.nut` (new)
  - `scripts/items/misc/anatomist/ssu_enraged_hyena_sequence_item.nut` (new)
  - `scripts/items/misc/anatomist/ssu_hyena_sequence_item.nut` (new)
  - `mod_sellswords/hooks/entity/tactical/enemies/hyena.nut` (new)
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_basilisk_drone.nut` (new)
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_basilisk_sentry.nut` (new)
  - `mod_sellswords/hooks/entity/tactical/legend_enraged_hyena.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/alchemist_building.nut`
  - `mod_sellswords/config/ssu_sequence_logic.nut`
  - `mod_sellswords/strings.nut`

- Hostile sellswords can roll the Basilisk and Hyena Sequences, sellsword rangers the Basilisk one, each at 3% like their other Sequences. Desert Devils and Nomad Leaders split their 30% Snake Sequence chance evenly with the Enraged Strain of the Hyena Sequence, Executioners with the Sentry Strain of the Basilisk Sequence. Hostile humans with the Basilisk or Hyena Sequence can drop its weaker Strain
  - `mod_sellswords/hooks/entity/tactical/humans/desert_devil.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/executioner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/nomad_leader.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_banner.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_elite.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_lieutenant.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_polearm.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_ranger.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_sergeant.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_tank.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran_polearm.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran_ranger.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran_tank.nut`
  - `scripts/entity/tactical/humans/ssu_slayer.nut`
  - `mod_sellswords/config/ssu_sequence_logic.nut`

- The Direwolf Sequence uses the flags "direwolf" and "direwolf_w" instead of "werewolf" and "werewolf_w", to stay clear of lycanthropy in Legends (shhhhhh) Howl only reaches allies with the Direwolf Sequence
  - `mod_sellswords/config/ssu_sequence_logic.nut`
  - `scripts/skills/actives/ssu_howl_player.nut`
  - `mod_sellswords/strings.nut`

- Removed the SSU Resilient perk, the Legends version of Hold Out (Resilient) is used in its place. Hold Out keeps what the SSU perk added: negative status effects are 25% weaker and a second Sequence can be used without negative effects. Enemies that had the SSU perk have Hold Out, and every enemy with Hold Out now gets the weaker status effects
  - `scripts/skills/perks/perk_ssu_resilient.nut` (deleted)
  - `gfx/ui/perks/ssu_resilient.png` (deleted)
  - `gfx/ui/perks/ssu_resilient_bw.png` (deleted)
  - `mod_sellswords/config/ssu_y_perk_defs.nut`
  - `mod_sellswords/config/ssu_sequence_logic.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`
  - `mod_sellswords/hooks/scenarios/world/anatomists_scenario.nut`
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_donkey_background.nut`
  - `mod_sellswords/hooks/skills/effects/bleeding_effect.nut`
  - `mod_sellswords/hooks/skills/effects/dazed_effect.nut`
  - `mod_sellswords/hooks/skills/effects/distracted_effect.nut`
  - `mod_sellswords/hooks/skills/effects/insect_swarm_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_baffled_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_redback_spider_poison_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_zombie_poison_effect.nut`
  - `mod_sellswords/hooks/skills/effects/overwhelmed_effect.nut`
  - `mod_sellswords/hooks/skills/effects/spider_poison_effect.nut`
  - `mod_sellswords/hooks/skills/effects/staggered_effect.nut`
  - `mod_sellswords/hooks/skills/effects/stunned_effect.nut`
  - `mod_sellswords/hooks/skills/effects/withered_effect.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_elite.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_robber_baron.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_stollwurm.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_stollwurm_tail.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_betrayer.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_boss.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_chosen.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/hedge_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/knight.nut`
  - `mod_sellswords/hooks/hooks_enemies.nut`
  - `scripts/entity/tactical/enemies/ssu_conqueror.nut`
  - `scripts/entity/tactical/enemies/ssu_deathknight.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_enemy_archer.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_enemy_boss.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_enemy_grunt.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_enemy_shaman.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_enemy_tamer.nut`
  - `scripts/entity/tactical/enemies/ssu_dryad_enemy_warrior.nut`
  - `scripts/entity/tactical/enemies/ssu_fallenbetrayer.nut`
  - `scripts/entity/tactical/humans/ssu_baron.nut`
  - `scripts/entity/tactical/humans/ssu_baron02.nut`
  - `scripts/entity/tactical/humans/ssu_hedge_knight.nut`
  - `scripts/entity/tactical/humans/ssu_knight.nut`
  - `scripts/entity/tactical/humans/ssu_knightcommander.nut`
  - `scripts/entity/tactical/humans/ssu_sellsword_elite.nut`
  - `mod_sellswords/strings.nut`

- Removed Before the Storm, Patient Hunter from Legends takes its place in the Fit tree and on backgrounds with a fixed perk tree
  - `scripts/skills/perks/perk_ssu_beforethestorm.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/recover_skill.nut` (deleted)
  - `gfx/ui/perks/ssu_beforethestorm.png` (deleted)
  - `gfx/ui/perks/ssu_beforethestorm_bw.png` (deleted)
  - `mod_sellswords/config/ssu_y_perk_defs.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`
  - `mod_sellswords/strings.nut`

- The free attack of Audacious Charge deals 50% damage instead of 10%, and 75% with Grand Slam
  - `scripts/skills/actives/ssu_charge.nut`
  - `mod_sellswords/strings.nut`

- Total Cover now doubles the Block of its user and gives adjacent allies 50% of that Block, it requires a shield. Removed its damage reduction on Shieldwall along with the two Shieldwall hooks, whose tooltips still showed the defense values from before Legends moved Shieldwall to Block
  - `scripts/skills/perks/perk_ssu_totalcover.nut`
  - `scripts/skills/effects/ssu_bolstered_effect.nut`
  - `mod_sellswords/hooks/skills/actives/shieldwall.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/shieldwall_effect.nut` (deleted)
  - `mod_sellswords/strings.nut`

- Bullseye hook now only adds Mark Target on top of the Legends version of the perk
  - `mod_sellswords/hooks/skills/perks/perk_bullseye.nut`
  - `mod_sellswords/strings.nut`

- Legends renamed the skill to legend_unleash_warbear_skill
  - `mod_sellswords/hooks/skills/actives/legend_unleash_bear_skill.nut -> legend_unleash_warbear_skill.nut`

- Everything that changed TargetAttractionMult now changes the new Legends AggroMult instead, values are the same. AggroMult only changes how likely enemies are to attack the unit, AI allies no longer treat it as someone to protect. The ghost possess AI and the morale check on a dying ally read both values, so they behave as before
  - `mod_sellswords/hooks/skills/effects/indomitable_effect.nut`
  - `scripts/items/legend_armor/cloak/ssu_necro_lorekeeper_body.nut`
  - `scripts/items/legend_helmets/vanity/ssu_necro_lorekeeper_head.nut`
  - `scripts/skills/effects/ssu_adrenaline_consequential_effect.nut`
  - `scripts/skills/effects/ssu_necro_ghost_possessed_effect.nut`
  - `scripts/skills/perks/perk_ssu_rangeddefense.nut`
  - `scripts/skills/perks/perk_ssu_stamina.nut`
  - `scripts/ai/tactical/behaviors/ssu_necro_ai_ghost_possess.nut`
  - `mod_sellswords/hooks/entity/tactical/actor.nut`

- Removed the SSU Beast Armours (Legends yoinked)
  - `scripts/items/legend_armor/plate/ssu_lindwurm_armor.nut` (deleted)
  - `scripts/items/legend_armor/plate/ssu_named_lindwurm_armor.nut` (deleted)
  - `scripts/items/legend_helmets/helm/ssu_lindwurm_helmet.nut` (deleted)
  - `scripts/items/legend_helmets/helm/ssu_named_lindwurm_helmet.nut` (deleted)
  - `scripts/crafting/blueprints/ssu_lindwurm_helmet_layered_blueprint.nut` (deleted)
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/chest/legend_lindwurm_armor_blueprint.nut` (deleted)
  - `mod_sellswords/hooks/config/blueprints.nut`
  - `mod_sellswords/config/ssu_armors.nut`
  - `mod_sellswords/config/ssu_helmets.nut`
  - `mod_sellswords/config/ssu_items.nut`
  - `mod_sellswords/config/ssu_z_blueprint_defs.nut`
  - `mod_sellswords/strings.nut`

- The Legends Lindwurm armour has the durability and weight of the SSU one it replaced (130 and -14, Legends has 60 and -6)
  - `mod_sellswords/hooks/items/legend_armor/named/legend_lindwurm_scale_armor.nut` (new)

- Disarm uses the new Legends addHitChanceBonus for its hit chance, so bonuses from perks are no longer dropped from its tooltip
  - `mod_sellswords/hooks/skills/actives/disarm_skill.nut`

- Removed the SSU arena system (Legends yoinked)
  - `mod_sellswords/hooks/entity/world/settlements/buildings/arena_building.nut` (deleted)
  - `mod_sellswords/hooks/ui/screens/tooltip/tooltip_events.nut`
  - `mod_sellswords/strings.nut`

- Removed the SSU Legendary Armours (Legends yoinked)
  - `scripts/items/legend_armor/plate/ssu_emperors_armor.nut` (deleted)
  - `scripts/items/legend_armor/plate/ssu_ijirok_armor.nut` (deleted)
  - `scripts/items/legend_helmets/helm/ssu_emperors_countenance.nut` (deleted)
  - `scripts/items/legend_helmets/helm/ssu_ijirok_helmet.nut` (deleted)
  - `mod_sellswords/config/ssu_armors.nut`
  - `mod_sellswords/config/ssu_helmets.nut`
  - `mod_sellswords/strings.nut`

- The Black Monolith and the Goblin City no longer drop the SSU Emperor armour and helmet on top of the ones the Legends events hand out. Killing the Ijirok gives the Legends armour and helmet, the hook only adds Winter's Touch to them now
  - `mod_sellswords/hooks/entity/world/locations/legendary/unique_goblin_city_location.nut` (deleted)
  - `mod_sellswords/hooks/entity/world/locations/legendary/black_monolith_location.nut`
  - `mod_sellswords/hooks/events/events/dlc4/location/tundra_elk_destroyed_event.nut`
  - `mod_sellswords/strings.nut`

- Removed the durability and weight hooks of the vanilla/Legends Emperor and Ijirok pieces
  - `mod_sellswords/hooks/items/helmets/legendary/emperors_countenance.nut` (deleted)
  - `mod_sellswords/hooks/items/helmets/legendary/ijirok_helmet.nut` (deleted)
  - `mod_sellswords/hooks/items/legend_armor/legendary/legend_emperors_armor.nut` (deleted)
  - `mod_sellswords/hooks/items/legend_armor/legendary/legend_ijirok_armor.nut` (deleted)

- The Battleheart and Dog Whisperer descriptions call the vanilla Underdog by its Legends name, Ironside
  - `mod_sellswords/strings.nut`

- The Legends Lindwurm armour and helmet are named pieces so the hooks now set what they roll (whoops)
  - `mod_sellswords/hooks/items/legend_armor/named/legend_lindwurm_scale_armor.nut`
  - `mod_sellswords/hooks/items/legend_helmets/named/legend_named_lindwurm_helmet.nut` (new)

- The backgrounds that started with a Legends Specialist perk start with another perk
  - `mod_sellswords/config/ssu_z_background_perks.nut`

- Removed the Legends Specialist perks from the SSU enemies and enemy hooks
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_farmhand.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_miner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_woodsman.nut`
  - `scripts/entity/tactical/humans/ssu_peasantblacksmith.nut`
  - `scripts/entity/tactical/humans/ssu_peasantbutcher.nut`
  - `scripts/entity/tactical/humans/ssu_peasantgravedigger.nut`
  - `scripts/entity/tactical/humans/ssu_peasantherbalist.nut`
  - `scripts/entity/tactical/humans/ssu_peasantminstrel.nut`
  - `scripts/entity/tactical/humans/ssu_retiredsoldier.nut`

- The Recover Lost Treasures contract picked the barbarian camp furthest away from the player, it now picks a random one within 25 tiles of the town
  - `mod_sellswords/config/ssu_factions.nut`
  - `scripts/contracts/contracts/ssu_explore_treasures_contract.nut`
  - `scripts/factions/contracts/ssu_explore_treasures_action.nut`

- The SSU origins are listed under their own Sellswords Updated header on the new campaign screen instead of Custom
  - `mod_sellswords/config/ssu_scenarios.nut` (new)
  - `mod_sellswords/strings.nut`

- Moved the SSU background perks from the bg itself to the background_perks list
  - `mod_sellswords/config/ssu_z_background_perks.nut`
  - `scripts/skills/backgrounds/ssu_dryad_archer_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_avatar_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_grunt_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_shaman_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_tamer_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_warrior_background.nut`
  - `scripts/skills/backgrounds/ssu_necro_ancient_auxiliary.nut`
  - `scripts/skills/backgrounds/ssu_necro_ancient_honour_guard.nut`
  - `scripts/skills/backgrounds/ssu_necro_ancient_legionary.nut`
  - `scripts/skills/backgrounds/ssu_necro_embalmbed_priest.nut`
  - `scripts/skills/backgrounds/ssu_necro_embalmbed_slave.nut`
  - `scripts/skills/backgrounds/ssu_necro_embalmbed_soldier.nut`
  - `scripts/skills/backgrounds/ssu_necro_fallen_hero.nut`
  - `scripts/skills/backgrounds/ssu_necro_necrosavant.nut`
  - `scripts/skills/backgrounds/ssu_necro_zombie.nut`
  - `scripts/skills/backgrounds/ssu_sellsword_background.nut`

- Added some OFF+ compat hooks
  - `mod_sellswords/load.nut`
  - `mod_sellswords/config/ssu_factions.nut`
  - `mod_sellswords/hooks_offplus/offp_mutant_wants_hazard_pay_event.nut` (new)

- The Sequence harvesting text of the Anatomist moved from its background description into a line of its tooltip, which also keeps the Legends tooltip lines now
  - `mod_sellswords/hooks/skills/backgrounds/anatomist_background.nut`
  - `mod_sellswords/strings.nut`

- Updated a bunch of tooltips to meet the new Legends effects
  - `mod_sellswords/strings.nut`
  - `mod_sellswords/hooks/skills/perks/perk_rebound.nut`

- Added the new Assistance perk to the Polearm tree (row 7)
  - `scripts/skills/perks/perk_ssu_assistance.nut` (new)
  - `scripts/skills/actives/ssu_assistance_skill.nut` (new)
  - `scripts/skills/effects/ssu_assistance_effect.nut` (new)
  - `mod_sellswords/hooks/skills/skill_container.nut` (new)
  - `scripts/ai/tactical/behaviors/ssu_ai_assistance.nut` (new)
  - `mod_sellswords/config/ssu_ai.nut`
  - `mod_sellswords/config/ssu_y_perk_defs.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_weapons.nut`
  - `mod_sellswords/strings.nut`
  - `brushes/ssu_weaponskills.brush`

- Fixed some BD/OFF+ compat issues
  - `mod_sellswords/hooks_offplus/offp_background_perks.nut` (new)
  - `mod_sellswords/hooks_bdplus/bdp_background_perks.nut` (new)
  - `mod_sellswords/load.nut`

- Updated various perk descriptions
  - `mod_sellswords/strings.nut`

- Fixed some broken hooks and shit cause of Legends updates
  - `mod_sellswords/strings.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_muscularity.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_lithe.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_last_stand.nut`

- Fixed Balance giving a third of the character's whole Melee Defense as Ranged Defense by accident (whoops)
  - `mod_sellswords/hooks/skills/perks/perk_legend_balance.nut`
  - `mod_sellswords/strings.nut`

- Legends moved the Throwing Spear to the offhand so I had to fix some shit
  - `mod_sellswords/hooks/skills/perks/perk_mastery_throwing.nut`
  - `scripts/skills/perks/perk_ssu_grandslam.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_champion.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/gladiator.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/nomad_leader.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_championhigh.nut`
  - `scripts/entity/tactical/humans/ssu_immortal.nut`

- Added the Enable Auto Level setting. When on, a level up raises every attribute instead of three chosen ones but by a smaller amount (roughly 2 points less)
  - `mod_sellswords/config/ssu_auto_level.nut` (new)
  - `ui/mods/mod_sellswords/ssu_auto_level.js` (new)
  - `mod_sellswords/hooks/entity/tactical/player.nut`
  - `scripts/!mods_preload/mod_sellswords.nut`

- Reworked the Gladiators origin, every gladiator now has one of seven Gladiator traits and gladiator recruits roll theirs when they show up for hire. All gladiators cost 50% more wages. The three starting gladiators are no longer Avatars, the campaign now ends when fewer than two gladiators are left, with a new event from the last gladiator. The last two gladiators can't be dismissed
  - `mod_sellswords/config/ssu_traits.nut` (new)
  - `mod_sellswords/hooks/scenarios/world/gladiators_scenario.nut`
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`
  - `mod_sellswords/hooks/skills/traits/glorious_endurance_trait.nut` (new)
  - `mod_sellswords/hooks/skills/traits/glorious_quickness_trait.nut` (new)
  - `mod_sellswords/hooks/skills/traits/glorious_resolve_trait.nut` (new)
  - `mod_sellswords/hooks/states/tactical_state.nut`
  - `mod_sellswords/hooks/ui/global/data_helper.nut` (new)
  - `mod_sellswords/hooks/ui/screens/character/character_screen.nut` (new)
  - `mod_sellswords/hooks_breditor/scripts/ssu_breditor_patch.nut`
  - `scripts/events/events/ssu_gladiators_end_event.nut` (new)
  - `scripts/skills/traits/ssu_gladiator_kraken_trait.nut` (new)
  - `scripts/skills/traits/ssu_gladiator_wolf_trait.nut` (new)
  - `scripts/skills/traits/ssu_gladiator_scorpion_trait.nut` (new)
  - `scripts/skills/traits/ssu_gladiator_hornet_trait.nut` (new)

- Footwork updated to the new Legends changes
  - `mod_sellswords/hooks/skills/actives/footwork.nut`
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`

- Added Desperado, Hashshashin and Orc Warlock fights to the Blazing Deserts+ arena
  - `mod_sellswords/hooks_bdplus/ssu_arena_compositions.nut` (new)
  - `scripts/arena/compositions/ssu_desperados_arena_composition.nut` (new)
  - `scripts/arena/compositions/ssu_hashshashins_arena_composition.nut` (new)
  - `scripts/arena/compositions/ssu_orc_warlock_arena_composition.nut` (new)

- Hashshashins now carry a Flash Pot or Fire Pot in their off hand and a second weapon in their bag, which they draw into the off hand to dual wield once the pot is thrown. Hashshashins gain Flux, Ambidextrous, Net Mastery and Quick Hands
  - `mod_sellswords/config/ssu_ai.nut`
  - `mod_sellswords/config/ssu_dual_wield.nut`
  - `scripts/ai/tactical/behaviors/ssu_ai_equip_offhand.nut` (new)
  - `scripts/entity/tactical/humans/ssu_hashshashin.nut`
  - `scripts/entity/tactical/humans/ssu_hashshashin_high.nut`
  - `scripts/entity/tactical/humans/ssu_hashshashin_low.nut`

- The Zombie and Skeleton Potions can now be crafted in every undead origin (The Cabal, Risen Legion, Master Necromancer and the Lorekeeper), through a hidden flag every bro of those origins has
  - `scripts/skills/special/ssu_necro_alchemy.nut` (new)
  - `mod_sellswords/hooks/scenarios/ssu_necro_alchemy.nut` (new)
  - `mod_sellswords/config/ssu_z_blueprint_defs.nut`
  - `mod_sellswords/strings.nut`

- Champion Orc Berserkers get their Berserker Mushrooms effect (it was granted as a perk, whoops)
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_berserker.nut`

- The wolf, hyena, and unhold cloaks of these enemies use the new Legends versions
  - `scripts/entity/tactical/humans/ssu_banditleaderwolf.nut`
  - `scripts/entity/tactical/humans/ssu_barbarian_championhigh.nut`
  - `scripts/entity/tactical/humans/ssu_hashshashin_high.nut`
  - `scripts/entity/tactical/humans/ssu_sellswordveteran_ranger.nut`

- Bandit Marauders roll the Deep Cervelliere instead of the Deep Sallet
  - `mod_sellswords/hooks/entity/tactical/enemies/bandit_marauder.nut`

- The break free AI now actually applies its score multipliers for webs and for low and high break free chances
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_break_free.nut`

- Removed the copy of the vanilla weapon durability loss, it overwrote the Legends version that stops both weapons losing durability when dual wielding
  - `mod_sellswords/hooks/items/weapons/weapon.nut` (deleted)

- Updated IDs that Legends renamed
  - `mod_sellswords/config/ssu_necro_loot.nut`
  - `mod_sellswords/hooks/entity/world/player_party.nut`
  - `mod_sellswords/hooks/skills/effects/disarmed_effect.nut`
  - `mod_sellswords/hooks/skills/effects/horrified_effect.nut`
  - `mod_sellswords/hooks/skills/effects/stunned_effect.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_carnage.nut`
  - `scripts/entity/tactical/ssu_necro_boss_undead_player.nut`
  - `scripts/entity/tactical/ssu_necro_ghost_player.nut`
  - `scripts/entity/tactical/ssu_necro_undead_player.nut`
  - `scripts/skills/backgrounds/ssu_necro_banshee.nut`
  - `scripts/skills/backgrounds/ssu_necro_ghost.nut`
  - `scripts/skills/backgrounds/ssu_necro_necrosavant.nut`
  - `scripts/skills/backgrounds/ssu_necro_skeledog.nut`
  - `scripts/skills/backgrounds/ssu_necro_zombie.nut`

- Fixed an accidental overwrite for the Legends versions
  - `mod_sellswords/hooks/skills/effects/riposte_effect.nut`
  - `mod_sellswords/hooks/skills/effects/insect_swarm_effect.nut`

- These hooks now call the original function instead of copying or skipping it
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_chosen.nut`
  - `mod_sellswords/hooks/scenarios/world/beast_hunters_scenario.nut`
  - `mod_sellswords/hooks/skills/actives/ghastly_touch.nut`
  - `mod_sellswords/hooks/skills/actives/legend_choke_skill.nut`
  - `mod_sellswords/hooks/skills/actives/miasma_skill.nut`
  - `mod_sellswords/hooks/skills/actives/raise_undead.nut`
  - `mod_sellswords/hooks/skills/actives/strike_skill.nut`
  - `mod_sellswords/hooks/skills/actives/zombie_bite.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_druid_background.nut`
  - `mod_sellswords/hooks/skills/effects/adrenaline_effect.nut`
  - `mod_sellswords/hooks/skills/effects/bleeding_effect.nut`
  - `mod_sellswords/hooks/skills/effects/goblin_overseer_potion_effect.nut`
  - `mod_sellswords/hooks/skills/effects/goblin_poison_effect.nut`
  - `mod_sellswords/hooks/skills/effects/staggered_effect.nut`
  - `mod_sellswords/hooks/skills/perks/perk_sundering_strikes.nut`
  - `mod_sellswords/hooks/skills/perks/perk_underdog.nut` (deleted)
  - `mod_sellswords/hooks/skills/racial/ghost_racial.nut`
  - `mod_sellswords/hooks/skills/racial/legend_mummy_racial.nut`
  - `mod_sellswords/hooks/skills/racial/skeleton_racial.nut`

- Removed hooks that only repeated the original function
  - `mod_sellswords/hooks/skills/actives/legend_miasma_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_piercing_bolt_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_lithe.nut`
  - `mod_sellswords/hooks/skills/racial/skeleton_racial.nut`

- Stunned halves Melee and Ranged Defense, -37% with Hold Out, instead of stacking on the Legends -25%
  - `mod_sellswords/hooks/skills/effects/stunned_effect.nut`

- These champions use the Legends champion gear and rules again, with the SSU named armor, helmets and the named spontoon added to the tables
  - `mod_sellswords/hooks/entity/tactical/humans/hedge_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/swordmaster.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_champion.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/nomad_leader.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/bandit_leader.nut`

- These spawn actions use the Legends logic, with its spawn timers and distance scaling, and city state armies march on the holy sites again
  - `mod_sellswords/hooks/factions/actions/send_undead_ambushers_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_barbarian_roamers_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_citystate_army_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_undead_roamers_action.nut` (deleted)

- The loot after a battle is the Legends looting system now, SSU only adds the zombie, skeleton, and zombie dog corpses for its summoning perks
  - `mod_sellswords/config/ssu_necro_loot.nut`

- These tooltips are now the Legends ones with the SSU changes added
  - `mod_sellswords/hooks/skills/actives/puncture.nut`
  - `mod_sellswords/hooks/skills/effects/stunned_effect.nut`
  - `mod_sellswords/hooks/skills/effects/indomitable_effect.nut`
  - `mod_sellswords/hooks/skills/effects/bleeding_effect.nut`
  - `mod_sellswords/hooks/scenarios/world/manhunters_scenario.nut`

- Removed checks for things Legends no longer has
  - `mod_sellswords/hooks/skills/actives/chop.nut`
  - `mod_sellswords/hooks/skills/actives/split_man.nut`
  - `mod_sellswords/hooks/skills/actives/bandage_ally_skill.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_attack_splitshield.nut`
  - `mod_sellswords/hooks/config/tactical_entity_common.nut`
  - `mod_sellswords/hooks/entity/world/player_party.nut`
  - `mod_sellswords/hook_helper.nut`
  - `scripts/skills/actives/ssu_necro_ghost_possess.nut`
  - `scripts/skills/racial/ssu_necro_ghost_knight_boss_racial.nut`

- Updated more IDs to what Legends has now
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_attack_throw_net.nut`
  - `mod_sellswords/hooks/skills/actives/legend_piercing_bolt_skill.nut`
  - `mod_sellswords/config/ssu_necro_loot.nut`
  - `scripts/skills/actives/ssu_staff_sweep.nut`
  - `scripts/skills/perks/perk_ssu_necro_zombie_puppet.nut`
  - `scripts/skills/perks/perk_ssu_armor_mastery_cloth.nut`
  - `scripts/skills/backgrounds/ssu_dryad_warrior_background.nut`
  - `scripts/skills/backgrounds/ssu_necro_banshee.nut`
  - `scripts/skills/backgrounds/ssu_necro_ghost.nut`
  - `scripts/skills/backgrounds/ssu_necro_skeledog.nut`
  - `scripts/skills/backgrounds/ssu_necro_zombie.nut`

- Navigator checks for its own Guided Steps effect, and the effect follows the Legends Pathfinder rules
  - `scripts/skills/perks/perk_ssu_navigator.nut`
  - `scripts/skills/effects/ssu_steps_guided_temp.nut`

- Removed the hook for sceggar
  - `mod_sellswords/hooks/skills/backgrounds/legend_beggar_commander_op_background.nut` (deleted)

- Champion Oathbringers get the champion icon and the Legends champion gear
  - `mod_sellswords/hooks/entity/tactical/humans/oathbringer.nut`

- Champion Orc Berserkers no longer get Nimble twice
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_berserker.nut`

- Throw Dirt uses the Legends skill and tooltip, and only stays usable more than once per battle
  - `mod_sellswords/hooks/skills/actives/throw_dirt_skill.nut`

- These effects run the Legends version with the SSU changes on top
  - `mod_sellswords/hooks/skills/effects/staggered_effect.nut`
  - `mod_sellswords/hooks/skills/effects/stunned_effect.nut`
  - `mod_sellswords/hooks/skills/effects/withered_effect.nut`
  - `mod_sellswords/hooks/skills/effects/spider_poison_effect.nut`
  - `mod_sellswords/hooks/skills/effects/debilitating_attack_effect.nut`
  - `mod_sellswords/hooks/skills/special/double_grip.nut`

- These skills run the Legends version with the SSU changes on top, so costs, hit chances and tooltips follow Legends
  - `mod_sellswords/hooks/skills/actives/split_shield.nut`
  - `mod_sellswords/hooks/skills/actives/strike_skill.nut`
  - `mod_sellswords/hooks/skills/actives/hook.nut`
  - `mod_sellswords/hooks/skills/actives/rotation.nut`
  - `mod_sellswords/hooks/skills/actives/split_man.nut`
  - `mod_sellswords/hooks/skills/actives/puncture.nut`
  - `mod_sellswords/hooks/skills/actives/aimed_shot.nut`
  - `mod_sellswords/hooks/skills/actives/knock_over_skill.nut`
  - `mod_sellswords/hooks/skills/actives/stab.nut` (deleted)

- Return Item contracts use the Legends item names, and the ranged companion uses the Legends starting gear
  - `mod_sellswords/hooks/contracts/contracts/return_item_contract.nut`
  - `mod_sellswords/hooks/skills/backgrounds/companion_ranged_background.nut`

- Removed the hooks on the vanilla mutation potion effects (we don't use them here)
  - `mod_sellswords/hooks/skills/effects/alp_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/ancient_priest_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/direwolf_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/fallen_hero_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/geist_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/goblin_grunt_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/goblin_overseer_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/honor_guard_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/hyena_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/lindwurm_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/nachzehrer_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/necrosavant_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/orc_berserker_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/orc_warlord_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/orc_warrior_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/orc_young_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/schrat_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/serpent_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/skeleton_warrior_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/unhold_potion_effect.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/wiederganger_potion_effect.nut` (deleted)

- Hostile humans with the Direwolf Sequence get only the Direwolf Sequence, no longer the Alp potion effect as well
  - `mod_sellswords/config/ssu_sequence_logic.nut`

- Removed the morale check hook, Legends handles it now
  - `mod_sellswords/hooks/entity/tactical/player.nut`

- Removed bandage hook cause there are no perks for it anymore
  - `mod_sellswords/hooks/skills/actives/bandage_ally_skill.nut`

- The skull hammer now rolls the Legends looks plus the SSU one as a third variant, the SSU Two-Handed Skull Hammer copy is gone
  - `mod_sellswords/hooks/items/weapons/barbarians/skull_hammer.nut`
  - `scripts/items/weapons/barbarians/ssu_barbarian_hammer.nut` (deleted)

- Renamed the brush sprites and their images
  - `unpacked_brushes`
  - `mod_sellswords/config/ssu_a_global.nut`

- Removed the spontoons, enemies and shops use the Legends halberd and named halberd instead
  - `scripts/items/weapons/ssu_spontoon01.nut` (deleted)
  - `scripts/items/weapons/ssu_spontoon02.nut` (deleted)
  - `scripts/items/weapons/ssu_spontoon03.nut` (deleted)
  - `scripts/items/weapons/named/ssu_named_spontoon.nut` (deleted)
  - `scripts/skills/actives/ssu_strike.nut` (deleted)
  - `mod_sellswords/hooks/skills/actives/thrust.nut`

- Removed the SSU weapons that Legends has now
  - `scripts/items/weapons/named/ssu_named_goedendag.nut` (deleted)
  - `scripts/items/weapons/named/ssu_named_fan_axe.nut` (deleted)
  - `scripts/items/weapons/barbarians/ssu_barbarian_mace.nut` (deleted)
  - `scripts/items/weapons/ssu_heavy_goedendag.nut` (deleted)
  - `mod_sellswords/config/ssu_items.nut`

- The SSU helmet sets use the Legends facemask, chaperon and helm adornment layers instead of SSU copies
  - `mod_sellswords/config/ssu_helmets.nut`
  - `scripts/items/legend_helmets/top/ssu_named_mask.nut` (deleted)
  - `scripts/items/legend_helmets/helm/ssu_adorned_closed_flat_top_with_mail.nut` (deleted)
  - `scripts/items/legend_helmets/vanity/ssu_adorned_closed_flat_top_with_mail_vanity.nut` (deleted)
  - `scripts/items/legend_helmets/vanity/ssu_adorned_heavy_vanity.nut` (deleted)

- Removed the Rapid March perk
  - `mod_sellswords/config/ssu_y_perk_defs.nut`
  - `scripts/skills/perks/perk_ssu_rapidmarch.nut` (deleted)
  - `scripts/skills/actives/ssu_rapidmarch_skill.nut` (deleted)
  - `scripts/skills/effects/ssu_rapidmarch_effect.nut` (deleted)

- SSU skills now show their actives on use (added them to brushes)
  - `unpacked_brushes/ssu_orientation/metadata.xml`
  - `unpacked_brushes/ssu_necro_entities/skills/active_black_book.png`
  - `scripts/skills/actives/ssu_assistance_skill.nut`
  - `scripts/skills/actives/ssu_charge.nut`
  - `scripts/skills/actives/ssu_clarity_skill.nut`
  - `scripts/skills/actives/ssu_earth_hammer_smite_skill.nut`
  - `scripts/skills/actives/ssu_jab.nut`
  - `scripts/skills/actives/ssu_throw_acid_flask_02.nut`
  - `scripts/skills/actives/ssu_throw_net_free.nut`
  - `scripts/items/weapons/named/ssu_named_orc_sword_2h.nut`
  - `mod_sellswords/hooks/items/weapons/greenskins/legend_man_mangler.nut`
  - `mod_sellswords/hooks/items/weapons/named/legend_named_longsword.nut`

- Removed the Gravedigger, Herbalist, Juggler and Killer bandit units, Legends is dropping those peasant enemies too
  - `mod_sellswords/config/ssu_a_global.nut`
  - `mod_sellswords/config/ssu_a_spawn_troops.nut`
  - `mod_sellswords/config/ssu_faction_sellswords.nut`
  - `mod_sellswords/config/ssu_spawnlist_bandits.nut`
  - `mod_sellswords/config/ssu_z_spawnlist_enhanced_units.nut`
  - `mod_sellswords/config/ssu_z_spawnlist_units.nut`
  - `mod_sellswords/hooks/config/z_legends_fav_enemies.nut`
  - `scripts/entity/tactical/humans/ssu_peasantgravedigger.nut` (deleted)
  - `scripts/entity/tactical/humans/ssu_peasantherbalist.nut` (deleted)
  - `scripts/entity/tactical/humans/ssu_peasantjuggler.nut` (deleted)
  - `scripts/entity/tactical/humans/ssu_peasantkiller.nut` (deleted)

- Reworked the SSU spawnlists for the Legends spawnlist revamp, SSU leaders now sit in the `Fixed` list of a party and no longer double the ones Legends adds
  - `mod_sellswords/hook_helper.nut`
  - `mod_sellswords/config/ssu_spawnlist_bandits.nut`
  - `mod_sellswords/config/ssu_spawnlist_barbarians.nut`
  - `mod_sellswords/config/ssu_spawnlist_greenskin_invasion.nut`
  - `mod_sellswords/config/ssu_spawnlist_nobles.nut`
  - `mod_sellswords/config/ssu_spawnlist_nomads.nut`
  - `mod_sellswords/config/ssu_spawnlist_orc.nut`
  - `mod_sellswords/config/ssu_spawnlist_southern.nut`
  - `mod_sellswords/config/ssu_z_spawnlist_enhanced_units.nut`
  - `mod_sellswords/config/ssu_z_spawnlist_units.nut`
  - `mod_sellswords/hooks/config/world_entity_common.nut` (deleted)

- Fixed the Barbarian King's Chosen party never getting its Beastmasters and the rebellion parties never getting their Hedge Knight
  - `mod_sellswords/config/ssu_z_spawnlist_units.nut`

- Removed the SSU hooks on the Legends Scaling Beggar origin, Legends removed it
  - `mod_sellswords/config/ssu_z_background_perks.nut`
  - `mod_sellswords/hooks/scenarios/world/legends_scaling_beggar_scenario.nut` (deleted)


-----------------------------------------------------------------------------------------------------

## 8.5.2

- reverted wrong file deleted - chopeks
  - `mod_sellswords/mod_sellswords/hooks_ptr/config/z_perks_tree_traits.nut`
  - `mod_sellswords/mod_sellswords/hooks/config/z_perks_tree_traits.nut`

- fixed dryad spear crashing towns - chopeks
  - `mod_sellswords/scripts/items/weapons/dryad/dryad_spear.nut`


-----------------------------------------------------------------------------------------------------

## 8.5.1

- fixed grand slam granting pen instead damage - chopeks
  - `mod_sellswords/hooks/skills/special/double_grip.nut`
  - `mod_sellswords/hooks/skills/actives/legend_puncture_parry_dagger_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_redback_puncture_skill.nut`
  - `mod_sellswords/hooks/skills/actives/puncture.nut`
  - `mod_sellswords/hooks/skills/perks/perk_duelist.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_muscularity.nut`
  - `mod_sellswords/hooks/skills/effects/riposte_effect.nut`
  - `mod_sellswords/config/strings.nut`

- fixed orc berserker hook - chopeks
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_berserker.nut`

- removed debilitate hook, not needed at all - chopeks
  - `mod_sellswords/hooks/skills/perks/perk_debilitate.nut`

- removed songs changes, legends does it better anyway - chopeks
  - `mod_sellswords/hooks/skills/effects/legend_drums_of_life_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_drums_of_war_effect.nut`

- fixed field treats - chopeks
  - `mod_sellswords/hooks/skills/perks/perk_bullseye.nut`

- fixed field treats - chopeks
  - `mod_sellswords/hooks/skills/actives/legend_field_treats_skill.nut`

- fixed wrong lindy armor bp hook - chopeks
  - `mod_sellswords/hooks/crafting/blueprints/legend_lindwurm_armor_blueprint.nut`

- fixed bullseye hook - chopeks
  - `mod_sellswords/hooks/skills/perks/perk_bullseye.nut`

- removed knockback hook, legends does the same now, it was also renamed to wind up - chopeks
  - `mod_sellswords/hooks/skills/actives/legend_prepare_knockback_skill.nut`

- fixed gobbo warrior orientation icon - chopeks
  - `mod_sellswords/config/a_sellswords_global.nut`

- fixed null crash in action - chopeks
  - `mod_sellswords/hooks/factions/actions/send_military_army_action.nut`

- fixed gobbo warrior - Tiyne
  - `scripts/entity/tactical/enemies/crGoblinwarrior.nut`

- gave tooltips spa treatment - chopeks
  - `mod_sellswords/config/strings.nut`
  - `mod_sellswords/hooks/config/strings.nut`

- replace sling - Breaky
  - `mod_sellswords/hooks/scenarios/world/cultists_scenario.nut`

- Replace anchor
  - `mod_sellswords/hooks/entity/tactical/humans/militia_veteran.nut`
  - `mod_sellswords/hooks/hooks_humans/nut`
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`
  - `scripts/entity/tactical/humans/Solemner.nut`
  - `scripts/entity/tactical/humans/crBaron.nut`
  - `scripts/entity/tactical/humans/crBaron02.nut`
  - `scripts/entity/tactical/humans/crHonoraryknight.nut`
  - `scripts/entity/tactical/humans/crInfantry.nut`
  - `scripts/entity/tactical/humans/crRetiredsoldier.nut`
  - `scripts/entity/tactical/humans/crSellsword.nut`
  - `scripts/entity/tactical/humans/crSellsword_Polearm.nut`
  - `scripts/entity/tactical/humans/crSellsword_Tank.nut`

- Remove a vamp lord hairdo - Breaky
  - `scripts/entity/tactical/undead_player.nut`

- Hide the anatomist encounter name - Breaky
  - `scripts/encounters/events/cr_anatomist_recruit_encounter.nut`


-----------------------------------------------------------------------------------------------------

## 8.5.0

- bg fixes, arena fix, lindy tail fix
  - `mod_sellswords/scripts/skills/actives/crcleave.nut`
  - `mod_sellswords/scripts/skills/actives/serrated_axe.nut`
  - `mod_sellswords/scripts/skills/actives/twincleavers_1.nut`
  - `mod_sellswords/scripts/scenarios/sellswords_scenario.nut`
  - `mod_sellswords/scripts/events/events/legend_tournament_enter_event.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_donkey_background.nut`
  - `mod_sellswords/config/necro_loot.nut`

- Removed Full Force from various entities
  - `mod_sellswords/hooks/skills/perks/perk_legend_full_force.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/bandit_leader.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_bandit_warlord.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_mummy_heavy.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_mummy_queen.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_behemoth.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_elite.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_warlord.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_warrior.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/skeleton_boss.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/skeleton_heavy.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/skeleton_heavy_bodyguard.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_betrayer.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_boss.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_champion.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_chosen.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_madman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/executioner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/hedge_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/nomad_leader.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/officer.nut`
  - `scripts/entity/tactical/enemies/crConqueror.nut`
  - `scripts/entity/tactical/enemies/crDeathknight.nut`
  - `scripts/entity/tactical/enemies/crFallenbetrayer.nut`
  - `scripts/entity/tactical/enemies/crOrcPackleader.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_boss.nut`
  - `scripts/entity/tactical/humans/crBarbarianKing.nut`
  - `scripts/entity/tactical/humans/crBaron.nut`
  - `scripts/entity/tactical/humans/crBaron02.nut`
  - `scripts/entity/tactical/humans/crDesperado.nut`
  - `scripts/entity/tactical/humans/crDesperado_High.nut`
  - `scripts/entity/tactical/humans/crHedgeKnight.nut`
  - `scripts/entity/tactical/humans/crImmortal.nut`
  - `scripts/entity/tactical/humans/crKnight.nut`
  - `scripts/entity/tactical/humans/crKnight_guest.nut`
  - `scripts/entity/tactical/humans/crKnightcommander.nut`
  - `scripts/entity/tactical/humans/crLindwurm_slayer.nut`
  - `scripts/entity/tactical/humans/crSellsword.nut`
  - `scripts/entity/tactical/humans/crSellsword_Elite.nut`
  - `scripts/entity/tactical/humans/crSellsword_Tank.nut`
  - `scripts/entity/tactical/humans/crSlayer.nut`

- Replaced CCA with Point Blank
  - `scripts/entity/tactical/enemies/crGoblinwarrior.nut`
  - `scripts/entity/tactical/enemies/crZombieArbalester.nut`
  - `scripts/entity/tactical/humans/crArbalester_guest.nut`
  - `scripts/entity/tactical/humans/crBanditArbalester.nut`
  - `scripts/entity/tactical/humans/crBanditleaderwolf.nut`
  - `scripts/entity/tactical/humans/crBarbarianArbalester.nut`
  - `scripts/entity/tactical/humans/crMercenary.nut`
  - `scripts/entity/tactical/humans/crMercenaryranged.nut`
  - `scripts/entity/tactical/humans/crNomadArbalester.nut`

- Removed Unarmed Training
  - `mod_sellswords/hooks/skills/perks/perk_legend_unarmed_training.nut`

- Removed references to Full Force and Unarmed Training from config files
  - `mod_sellswords/hooks/config/z_perks_tree_defense.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_class.nut`
  - `mod_sellswords/hooks/config/z_legends_fav_enemies.nut`
  - `mod_sellswords/hooks/config/strings.nut`
  - `mod_sellswords/config/z_background_perks.nut`

- Removed all PTR hooks going forward
  - `mod_sellswords/hooks_ptr/*`

- Changed all references from StaffTree to StavesMagicTree. Swapped ChefClassTree to ChefProfessionTree
  - `scripts/skills/backgrounds/ssu_dryad_warrior_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_shaman_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_grunt_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_avatar_background.nut`
  - `scripts/skills/backgrounds/necro_lorekeeper.nut`
  - `scripts/skills/backgrounds/necro_embalmbed_priest.nut`

- Replaced legend_named_flail with legend_named_ranged_flail
  - `mod_sellswords/hooks/items/weapons/named/legend_named_flail.nut -> */legend_named_ranged_flail.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Polearm.nut`

- Deleted Tumble hook (skill is completely different now)
  - `mod_sellswords/hooks/skills/perks/perk_legend_tumble.nut`

- Deleted Evasion's effect hook (skill is completely different now)
  - `mod_sellswords/hooks/skills/effects/legend_evasion_effect.nut`

- Fixed the Donkey background hooking onUpdate
  - `mod_sellswords/hooks/skills/backgrounds/legend_donkey_background.nut`

- Swapped Cloth Armour Mastery to check for Fashionable now Small Target was removed. Removed LegendUnarmedTraining references
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`

- Edited CustomPerkTree values
  - `mod_sellswords/hooks/skills/backgrounds/legend_ranger_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_ranger_background.nut`

- Edited hook to match 19.2 logic
  - `mod_sellswords/hooks/skills/perks/perk_legend_balance.nut`

- Added a check for bleed-immune targets so they don't actually bleed
  - `mod_sellswords/hooks/skills/effects/bleeding_effect.nut`


-----------------------------------------------------------------------------------------------------

## 8.4.10

- Fixed 2h mining picks not spawning in towns with miner locations
  - `mod_sellswords/hooks/entity/world/settlements/buildings/marketplace_building.nut`

- Fixed Redback Poison dealing 1 damage
  - `mod_sellswords/hooks/skills/effects/legend_redback_spider_poison_effect.nut`

- Added missing Undead trees
  - `mod_sellswords/hooks_breditor/scripts/ssu_breditor_patch.nut`

- Changed AC to ACU in loadorder
  - `scripts/!mods_preload/mod_sellswords.nut`

- Added couple more names
  - `mod_sellswords/config/a_sellswords_character_names.nut`

- Removed bard skill hooks since they've been updated now
  - `mod_sellswords/hooks/skills/actives/legend_drums_of_life_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_drums_of_war_skill.nut`

- Added 50% less chance to hit allies on attack deviation
  - `mod_sellswords/hooks/skills/perks/perk_bullseye.nut`

- Added Hack formula and fixed tooltip
  - `scripts/skills/actives/serrated_axe.nut`

- Added new Hyena Fur Helmet
  - `brushes/chiru_equipment.brush`
  - `gfx/chiru_equipment.png`
  - `gfx/ui/items/legend_helmets/inventory_hyena_helm_01.png`
  - `mod_sellswords/hooks/items/legend_armor/legend_helmet_upgrade.nut`
  - `scripts/crafting/blueprints/hyena_helmet_layered_blueprint.nut`
  - `scripts/items/legend_helmets/vanity/hyena_helm.nut`


-----------------------------------------------------------------------------------------------------

## 8.4.9

- Fix the defeat mercenaries ambition - Breaky
  - `mod_sellswords/hooks/ambitions/defeat_mercenaries_ambition.nut`

- Fix anatomist recruit encounter - Breaky
  - `scripts/encounters/cr_anatomist_recruit_encounter.nut`

- Fix bomb skills - Breaky
  - `mod_sellswords/hooks/skills/actives/throw_acid_flask.nut`
  - `mod_sellswords/hooks/skills/actives/throw_daze_bomb_skill.nut`
  - `mod_sellswords/hooks/skills/actives/throw_fire_bomb_skill.nut`
  - `mod_sellswords/hooks/skills/actives/throw_holy_water.nut`
  - `mod_sellswords/hooks/skills/actives/throw_smoke_bomb_skill.nut`
  - `scripts/skills/actives/throw_acid_flask_02.nut`


-----------------------------------------------------------------------------------------------------

## 8.4.8

- Fixed SSU calling ::Const.Perks.updatePerkGroupTooltips() and breaking other mods - chopeks
  - `scripts/!mods_preload/mod_sellswords.nut`
  - `mod_sellswords/config/necro_perk_trees.nut`

- Fix spider poison ignoring holy flame - Celestial
  - `mod_sellswords/hooks/skills/effects/spider_poison_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_redback_spider_poison_effect.nut`

- Fix potential hook error in quick hands - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_quick_hands.nut`

- Remove the extra arband brush on hires in militia scenario - Breaky
  - `mod_sellswords/hooks/scenarios/world/militia_scenario.nut`

- Fix throw net hang - Breaky
  - `mod_sellswords/hooks/skills/actives/throw_net.nut`


-----------------------------------------------------------------------------------------------------

## 8.4.7

- Fixed shops selling stuff they shouldn't - chopeks
  - `mod_sellswords/entity/world/settlements/buildings/alchemist_building.nut`
  - `mod_sellswords/entity/world/settlements/buildings/armorsmith_building.nut`
  - `mod_sellswords/entity/world/settlements/buildings/fletcher_building.nut`
  - `mod_sellswords/entity/world/settlements/buildings/marketplace_building.nut`
  - `mod_sellswords/entity/world/settlements/buildings/marketplace_oriental_building.nut`
  - `mod_sellswords/entity/world/settlements/buildings/weaponsmith_building.nut`
  - `mod_sellswords/entity/world/settlements/buildings/weaponsmith_oriental_building.nut`

- Fix throw spear again - Breaky
  - `mod_sellswords/hooks/skills/actives/throw_spear_skill.nut`

- Properly add furinkazan after taking evasion - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_legend_evasion.nut`

- Fix the 2 named slings missing sling bomb skills since we accidentally double them - Breaky
  - `scripts/items/weapons/named/named_northern_sling.nut`
  - `scripts/items/weapons/named/named_sling.nut`

- Deleted to use the new legends system - Breaky
  - `mod_sellswords/hooks/ui/screens/world/modules/camp_screen/camp_painter_dialog_module.nut`


-----------------------------------------------------------------------------------------------------

## 8.4.6

- Fix these to default to legends tooltips and hitchance bonuses - Breaky
  - `mod_sellswords/hooks/skills/actives/legend_ranged_flail_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_ranged_lash_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_scythe_cleave_skill.nut`

- Fix the sellswords scenario not having 25 bros in roster at max roster size - Breaky
  - `scripts/scenarios/world/sellswords_scenario.nut`

- Specialized bolts and arrows bonuses and debuffs were applied twice after a legends change - Breaky
  - `mod_sellswords/hooks/items/ammo/legend_armor_piercing_arrows.nut`
  - `mod_sellswords/hooks/items/ammo/legend_armor_piercing_bolts.nut`
  - `mod_sellswords/hooks/items/ammo/legend_broad_head_arrows.nut`
  - `mod_sellswords/hooks/items/ammo/legend_broad_head_bolts.nut`
  - `mod_sellswords/hooks/items/ammo/legend_large_armor_piercing_arrows.nut`
  - `mod_sellswords/hooks/items/ammo/legend_large_armor_piercing_bolts.nut`
  - `mod_sellswords/hooks/items/ammo/legend_large_broad_head_arrows.nut`
  - `mod_sellswords/hooks/items/ammo/legend_large_broad_head_bolts.nut`

- Remove `IsAgainstShields` property where I found it to improve ai - Breaky
  - `scripts/items/weapons/legend_heavy_goedendag.nut`
  - `scripts/items/weapons/named/named_fan_axe.nut`
  - `scripts/items/weapons/special/ssu_legendary_spear.nut`
  - `scripts/items/weapons/spontoon01.nut`
  - `scripts/items/weapons/spontoon02.nut`
  - `scripts/items/weapons/spontoon03.nut`
  - `scripts/items/weapons/ssu_kriegsmesser.nut`

- Rework this for legends changes - Breaky
  - `mod_sellswords/hooks/skills/actives/throw_spear_skill.nut`


-----------------------------------------------------------------------------------------------------

## 8.4.5

- Fix a specialist weapon perk tooltip - Breaky
  - `mod_sellswords/hooks/config/strings.nut`

- Add back escape artist - Breaky
  - `mod_sellswords/hooks/config/z_perks_tree_class.nut`
  - `mod_sellswords/hooks/states/world_state.nut`

- Update/remove these so they use the legends system - Breaky
  - `mod_sellswords/hooks/items/tools/acid_flask_item.nut`
  - `mod_sellswords/hooks/items/tools/daze_bomb_item.nut`
  - `mod_sellswords/hooks/items/tools/fire_bomb_item.nut`
  - `mod_sellswords/hooks/items/tools/holy_water_item.nut`
  - `mod_sellswords/hooks/items/tools/smoke_bomb_item.nut`
  - `mod_sellswords/hooks/states/world/asset_manager.nut`
  - `scripts/items/tools/acid_flask_item_02.nut`

- Maybe fix follow up - Breaky
  - `scripts/skills/perks/perk_crBackswing.nut`


-----------------------------------------------------------------------------------------------------

## 8.4.4

- added starting perk to gladiator prizefighther - Maher
  - `mod_sellswords/mod_sellswords/config/z_background_perks.nut`

- removed coup de grace changes in favor of legends changes - chopeks
  - `mod_sellswords/mod_sellswords/hooks/skills/perks/perk_coup_de_grace.nut`

- tooltip fixes - Celestial
  - `mod_sellswords/mod_sellswords/hooks/config/strings.nut`

- fixed tournament check - chopeks
  - `mod_sellswords/scripts/events/events/legend_tournament_enter_event.nut`

- Fix the specialist bonuses for strike - Breaky
  - `mod_sellswords/hooks/skills/actives/strike_skill.nut`
- Fix throw spear hitting with the power of the sun - Breaky
  - `mod_sellswords/hooks/skills/actives/throw_spear_skill.nut`

- Reintroduce strenght in numbers to these enemies to account for the backstabber change - Breaky
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_warlord.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_young.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/wolf.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_noble_halberdier.nut`
  - `scripts/entity/tactical/enemies/crDeathknight.nut`
  - `scripts/entity/tactical/enemies/crFallenbetrayer.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider00.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider01.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider02.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider03.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider04.nut`
  - `scripts/entity/tactical/enemies/crGoblinwarrior.nut`
  - `scripts/entity/tactical/enemies/crOrcVanguard.nut`
  - `scripts/entity/tactical/enemies/crSkeleton.nut`
  - `scripts/entity/tactical/enemies/crSkeleton_pol.nut`
  - `scripts/entity/tactical/enemies/crZombieArbalester.nut`
  - `scripts/entity/tactical/enemies/crZombieBillman.nut`
  - `scripts/entity/tactical/enemies/crZombieFootman.nut`
  - `scripts/entity/tactical/enemies/crZombieZweihander.nut`
  - `scripts/entity/tactical/enemies/crZombieswordmaster.nut`
  - `scripts/entity/tactical/enemies/dryad_wolf.nut`
  - `scripts/entity/tactical/humans/crBanditleaderwolf.nut`
  - `scripts/entity/tactical/humans/crBarbarianChampionhigh.nut`
  - `scripts/entity/tactical/humans/crBarbarianZerker_High.nut`
  - `scripts/entity/tactical/humans/crBarbarianZerker_Low.nut`
  - `scripts/entity/tactical/humans/crBarbblacksmith.nut`
  - `scripts/entity/tactical/humans/crDesperado.nut`
  - `scripts/entity/tactical/humans/crDesperado_High.nut`
  - `scripts/entity/tactical/humans/crDesperado_Low.nut`
  - `scripts/entity/tactical/humans/crDesperado_Weak.nut`
  - `scripts/entity/tactical/humans/crGuardsman.nut`
  - `scripts/entity/tactical/humans/crGuardsman_pol.nut`
  - `scripts/entity/tactical/humans/crImmortal.nut`
  - `scripts/entity/tactical/humans/crLindwurm_slayer.nut`
  - `scripts/entity/tactical/humans/crNomadScavenger.nut`
  - `scripts/entity/tactical/humans/crOutlander.nut`
  - `scripts/entity/tactical/humans/crRetiredsoldier.nut`
  - `scripts/entity/tactical/humans/crRetiredsoldierpol.nut`
  - `scripts/entity/tactical/humans/crSellsword.nut`
  - `scripts/entity/tactical/humans/crSellsword_Banner.nut`
  - `scripts/entity/tactical/humans/crSellsword_Elite.nut`
  - `scripts/entity/tactical/humans/crSellsword_Lieutenant.nut`
  - `scripts/entity/tactical/humans/crSellsword_Polearm.nut`
  - `scripts/entity/tactical/humans/crSellsword_Sergeant.nut`
  - `scripts/entity/tactical/humans/crSellsword_Tank.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Polearm.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Tank.nut`
  - `scripts/entity/tactical/humans/crSlaveowner.nut`
  - `scripts/entity/tactical/humans/crSlayer.nut`
  - `scripts/entity/tactical/humans/crSquire.nut`
  - `scripts/entity/tactical/humans/crSquireFencer.nut`
  - `scripts/entity/tactical/humans/crSquireLow.nut`
  - `scripts/entity/tactical/humans/crSquire_guest.nut`
  - `scripts/entity/tactical/humans/crSquire_normal.nut`

- Fix the hoods and add 1 more to the list - Breaky
  - `mod_sellswords/config/chiru_helmets.nut`

- Fix wrongly referenced named great khopesh - Breaky
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_mummy_heavy.nut`

- Fix a bug with guardian where the mdef isn't increased like it should - Breaky
  - `scripts/skills/effects/crbolstered_effect.nut`


-----------------------------------------------------------------------------------------------------

## 8.4.3

- fixed wrong throwing const - chopeks
  - `mod_sellswords/hooks/skills/perks/perk_legend_muscularity.nut`

- fixed crash in holy war southern action - chopeks
  - `mod_sellswords/hooks/factions/actions/send_citystate_army_action.nut`

- fixed wrong const in knockback - chopeks
  - `mod_sellswords/hooks/skills/effects/legend_knockback_prepared_effect.nut`

- fixed isAttackable check for these skills - chopeks
  - `mod_sellswords/hooks/skills/effects/debilitating_attack_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_bleed_prepared_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_graze_prepared_effect.nut`
  - `mod_sellswords/hooks/skills/perks/perk_fast_adaption.nut`
  - `scripts/skills/effects/crfearsome_effect.nut`
  - `scripts/skills/effects/hook_prepared_effect.nut`
  - `scripts/skills/effects/kuangzhanshinuhou_effect.nut`
  - `scripts/skills/perks/perk_crBackswing.nut`
  - `scripts/skills/perks/perk_crBattlerhaposdy.nut`
  - `scripts/skills/perks/perk_crTrumpcard.nut`


-----------------------------------------------------------------------------------------------------

## 8.4.2

- Fix knockback prepared effect - Breaky
  - `mod_sellswords/hooks/skills/effects/legend_knockback_prepared_effect.nut`

- Rename to carnage - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_legend_slaughter.nut`

- Remove these because of duplicated features - Breaky
  - `mod_sellswords/hooks/skills/actives/legend_root_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_voulge_decapitate_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_blacksmith.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_butcher.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_cultist.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_farmhand.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_gravedigger.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_herbalist.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_militia.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_miner.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_poacher.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_prisoner.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_woodsman.nut`

- Check if entity is attackable for these skills - Breaky
  - `mod_sellswords/hooks/skills/effects/debilitating_attack_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_bleed_prepared_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_graze_prepared_effect.nut`
  - `mod_sellswords/hooks/skills/perks/perk_fast_adaption.nut`
  - `scripts/skills/effects/crfearsome_effect.nut`
  - `scripts/skills/effects/hook_prepared_effect.nut`
  - `scripts/skills/effects/kuangzhanshinuhou_effect.nut`
  - `scripts/skills/perks/perk_crBackswing.nut`
  - `scripts/skills/perks/perk_crBattlerhaposdy.nut`
  - `scripts/skills/perks/perk_crTrumpcard.nut`

- Make the anatomist potions sellable - Breaky
  - `mod_sellswords/hooks/items/misc/anatomist/anatomist_potion_item.nut`

- Remove the doubled ap recovery on shield destroyed - Breaky
  - `mod_sellswords/hooks/skills/actives/split_shield.nut`

- Fix throw net in accordance to legends changes - Breaky
  - `mod_sellswords/hooks/skills/actives/throw_net.nut`

- Simplify the throw spear hook - Breaky
  - `mod_sellswords/hooks/skills/actives/throw_spear_skill.nut`


-----------------------------------------------------------------------------------------------------

## 8.4.1

- switch to new legends hook for damage - Breaky
  - `mod_sellswords/hooks/skills/effects/bleeding_effect.nut`

- Replace reach advantage in the two handed tree - Breaky
  - `mod_sellswords/hooks/config/z_perks_tree_weapons.nut`

- Fix a bug preventing the stun effects from occuring - Breaky
  - `scripts/skills/actives/zcr_charge.nut`

- Fixed spawn lists, also Stronghold should work properly with SSU now - chopeks
  - `mod_sellswords/config/spawnlist_bandits.nut`
  - `mod_sellswords/config/spawnlist_barbarians.nut`
  - `mod_sellswords/config/spawnlist_dryad.nut`
  - `mod_sellswords/config/spawnlist_goblins.nut`
  - `mod_sellswords/config/spawnlist_greenskin_invasion.nut`
  - `mod_sellswords/config/spawnlist_nobles.nut`
  - `mod_sellswords/config/spawnlist_nomads.nut`
  - `mod_sellswords/config/spawnlist_orc.nut`
  - `mod_sellswords/config/spawnlist_southern.nut`
  - `mod_sellswords/config/spawnlist_zombies.nut`

- Fixed null when applying LegendStrengthInNumbers perk - chopeks
  - `mod_sellswords/config/y_perk_defs.nut`

- Add back backstabber where relevant - Breaky
  - `mod_sellswords/hooks/config/z_perks_tree_weapons.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`

- Fix bleeding effect - Breaky
  - `mod_sellswords/hooks/skills/effects/bleeding_effect.nut`


-----------------------------------------------------------------------------------------------------

## 8.4.0

.../mod_sellswords/config/a_sellswords_global.nut  
.../mod_sellswords/config/chiru_helmets.nut  
.../mod_sellswords/config/factions.nut  
.../mod_sellswords/config/necro_loot.nut  
.../mod_sellswords/config/z_background_perks.nut  
.../mod_sellswords/hooks/config/faction_traits.nut  
.../mod_sellswords/hooks/config/factions.nut  
.../mod_sellswords/hooks/config/strings.nut  
.../mod_sellswords/hooks/config/z_legends_fav_enemies.nut  
.../mod_sellswords/hooks/config/z_perks_tree_class.nut  
.../mod_sellswords/hooks/entity/tactical/enemies/bandit_leader.nut  
.../mod_sellswords/hooks/entity/tactical/enemies/bandit_raider.nut  
.../mod_sellswords/hooks/entity/tactical/enemies/legend_bandit_veteran.nut  
.../mod_sellswords/hooks/entity/tactical/enemies/vampire.nut  
.../mod_sellswords/hooks/entity/tactical/humans/barbarian_chosen.nut  
.../mod_sellswords/hooks/entity/tactical/humans/legend_noble_halberdier.nut  
.../mod_sellswords/hooks/entity/tactical/humans/legend_peasant_farmhand.nut  
.../mod_sellswords/hooks/entity/tactical/humans/legend_peasant_miner.nut  
.../mod_sellswords/hooks/entity/tactical/humans/legend_peasant_monk.nut  
.../mod_sellswords/hooks/entity/tactical/humans/legend_peasant_woodsman.nut  
.../mod_sellswords/hooks/entity/tactical/humans/militia_veteran.nut  
.../mod_sellswords/hooks/entity/tactical/humans/noble_billman.nut  
.../mod_sellswords/hooks/entity/world/settlements/buildings/marketplace_building.nut  
.../mod_sellswords/hooks/hooks_scenarios.nut  
.../mod_sellswords/hooks/items/tools/acid_flask_item.nut  
.../mod_sellswords/hooks/items/tools/daze_bomb_item.nut  
.../mod_sellswords/hooks/items/tools/fire_bomb_item.nut  
.../mod_sellswords/hooks/items/tools/holy_water_item.nut  
.../mod_sellswords/hooks/items/tools/smoke_bomb_item.nut  
.../mod_sellswords/hooks/items/weapons/greenskins/legend_man_mangler.nut  
.../mod_sellswords/hooks/items/weapons/legend_glaive.nut  
.../mod_sellswords/hooks/items/weapons/legend_military_voulge.nut  
.../mod_sellswords/hooks/items/weapons/legend_voulge.nut  
.../mod_sellswords/hooks/items/weapons/named/legend_named_voulge.nut  
.../mod_sellswords/hooks/skills/actives/bash.nut  
.../mod_sellswords/hooks/skills/actives/disarm_skill.nut  
.../mod_sellswords/hooks/skills/actives/hand_to_hand.nut  
.../mod_sellswords/hooks/skills/actives/knock_out.nut  
.../mod_sellswords/hooks/skills/actives/legend_chain_hook.nut  
.../mod_sellswords/hooks/skills/actives/legend_choke_skill.nut  
.../mod_sellswords/hooks/skills/actives/legend_great_slash.nut  
.../mod_sellswords/hooks/skills/actives/legend_scythe_cleave_skill.nut  
.../mod_sellswords/hooks/skills/actives/legend_staff_knock_out_skill.nut  
.../mod_sellswords/hooks/skills/actives/legend_unleash_animal_skill.nut  
.../mod_sellswords/hooks/skills/actives/throw_acid_flask.nut  
.../mod_sellswords/hooks/skills/actives/throw_daze_bomb_skill.nut  
.../mod_sellswords/hooks/skills/actives/throw_fire_bomb_skill.nut  
.../mod_sellswords/hooks/skills/actives/throw_holy_water.nut  
.../mod_sellswords/hooks/skills/actives/throw_smoke_bomb_skill.nut  
.../mod_sellswords/hooks/skills/actives/throw_spear_skill.nut  
.../mod_sellswords/hooks/skills/actives/unleash_wardog.nut  
.../mod_sellswords/hooks/skills/actives/unleash_wolf.nut  
.../mod_sellswords/hooks/skills/backgrounds/character_background.nut  
.../mod_sellswords/hooks/skills/backgrounds/legend_crusader_background.nut  
.../mod_sellswords/hooks/skills/effects/legend_knockback_prepared_effect.nut  
.../mod_sellswords/hooks/skills/effects/nachzehrer_potion_effect.nut  
.../mod_sellswords/hooks/skills/perks/perk_debilitate.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_athlete.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_blend_in.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_full_force.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_mastery_unarmed.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_muscularity.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_net_casting.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_shields_up.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_slaughter.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_smackdown.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_blacksmith.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_butcher.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_butcher_damage.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_cultist.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_farmhand.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_gravedigger.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_hammer_damage.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_herbalist.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_knife_damage.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_militia.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_militia_damage.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_miner.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_ninetails_damage.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_pickaxe_damage.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_pitchfork_damage.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_poacher.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_prisoner.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_shortbow_damage.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_shovel_damage.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_sickle_damage.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_woodaxe_damage.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_specialist_woodsman.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_twirl.nut  
.../mod_sellswords/hooks/skills/perks/perk_legend_unarmed_training.nut  
.../mod_sellswords/hooks/ui/screens/tooltip/tooltip_events.nut  
.../mod_sellswords/hooks_ptr/config/perks_tree_profession.nut  
.../mod_sellswords/hooks_ptr/skills/backgrounds/brawler_background.nut  
.../mod_sellswords/hooks_ptr/skills/backgrounds/legend_companion_melee_background.nut  
.../mod_sellswords/hooks_ptr/skills/perks/perk_ptr_dynamic_duo.nut  
.../mod_sellswords/hooks_ptr/skills/perks/perk_ptr_swordmaster_blade_dancer.nut  
.../scripts/!mods_preload/mod_sellswords.nut  
.../scripts/crafting/blueprints/cr_lindwurm_helmet_layered_blueprint.nut  
.../scripts/encounters/cr_anatomist_recruit_encounter.nut  
.../scripts/entity/tactical/enemies/crDeathknight.nut  
.../scripts/entity/tactical/enemies/crSkeleton.nut  
.../scripts/entity/tactical/enemies/crSkeleton_pol.nut  
.../scripts/entity/tactical/enemies/crZombieBillman.nut  
.../scripts/entity/tactical/enemies/crZombieZweihander.nut  
.../scripts/entity/tactical/humans/crBanditBillman.nut  
.../scripts/entity/tactical/humans/crBanditZweihander.nut  
.../scripts/entity/tactical/humans/crBanditleaderwolf.nut  
.../scripts/entity/tactical/humans/crBarbarianBillman.nut  
.../scripts/entity/tactical/humans/crBarbarianChampionhigh.nut  
.../scripts/entity/tactical/humans/crBarbarianZerker_High.nut  
.../scripts/entity/tactical/humans/crBarbarianZerker_Low.nut  
.../scripts/entity/tactical/humans/crBarbblacksmith.nut  
.../scripts/entity/tactical/humans/crBillman_guest.nut  
.../scripts/entity/tactical/humans/crImmortal.nut  
.../scripts/entity/tactical/humans/crKnight.nut  
.../scripts/entity/tactical/humans/crMercenary.nut  
.../scripts/entity/tactical/humans/crNomadZweihander.nut  
.../scripts/entity/tactical/humans/crPeasantblacksmith.nut  
.../scripts/entity/tactical/humans/crPeasantbutcher.nut  
.../scripts/entity/tactical/humans/crPeasantgravedigger.nut  
.../scripts/entity/tactical/humans/crPeasantherbalist.nut  
.../scripts/entity/tactical/humans/crPeasantminstrel.nut  
.../scripts/entity/tactical/humans/crRetiredsoldier.nut  
.../scripts/entity/tactical/humans/crSellsword.nut  
.../scripts/entity/tactical/humans/crSellsword_Polearm.nut  
.../scripts/entity/tactical/humans/crSellsword_Tank.nut  
.../scripts/entity/tactical/humans/crSellsword_Ranger.nut  
.../scripts/entity/tactical/humans/crSellswordveteran.nut  
.../scripts/entity/tactical/humans/crSellswordveteran_Polearm.nut  
.../scripts/entity/tactical/humans/crSellswordveteran_Tank.nut  
.../scripts/entity/tactical/humans/crSlayer.nut  
.../scripts/entity/tactical/humans/crZweihander_guest.nut  
.../scripts/items/ammo/forest_heart_ammo.nut  
.../scripts/items/ammo/quiver_of_bleeding_arrows.nut  
.../scripts/items/ammo/quiver_of_bleeding_bolts.nut  
.../scripts/items/ammo/quiver_of_fire_arrows.nut  
.../scripts/items/ammo/quiver_of_fire_bolts.nut  
.../scripts/items/ammo/quiver_of_freezing_arrows.nut  
.../scripts/items/ammo/quiver_of_freezing_bolts.nut  
.../scripts/items/ammo/quiver_of_phantom_arrows.nut  
.../scripts/items/ammo/quiver_of_phantom_bolts.nut  
.../scripts/items/ammo/quiver_of_poisoned_arrows.nut  
.../scripts/items/ammo/quiver_of_poisoned_bolts.nut  
.../scripts/items/misc/anatomist/demon_alp_sequence_item.nut  
.../scripts/items/weapons/dryad/dryad_spear.nut  
.../scripts/items/weapons/dryad/dryad_staff.nut  
.../scripts/items/weapons/greenskins/cr_orc_staff.nut  
.../scripts/items/weapons/named/cr_named_orc_sword_2h.nut  
.../scripts/items/weapons/named/named_staff.nut  
.../scripts/scenarios/world/sellswords_scenario.nut  
.../scripts/skills/backgrounds/necro_ancient_honour_guard.nut  
.../scripts/skills/backgrounds/necro_ancient_legionary.nut  
.../scripts/skills/backgrounds/necro_banshee.nut  
.../scripts/skills/backgrounds/necro_embalmbed_soldier.nut  
.../scripts/skills/backgrounds/necro_fallen_hero.nut  
.../scripts/skills/backgrounds/necro_ghost.nut  
.../scripts/skills/backgrounds/ssu_dryad_warrior_background.nut  
.../scripts/skills/effects/phantom_strike_effect.nut  
v19.1 legends changes - chopeks, Breaky, Celestial


-----------------------------------------------------------------------------------------------------

## 8.3.12

- Fix the tooltip hitchance issues - Breaky
  - `mod_sellswords/hooks/skills/actives/throw_spear_skill.nut`

- `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_behemoth.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/orc_berserker.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/orc_warlord.nut`

- Updated messed up weapon names in orcs loot table - chopeks
  - `scripts/entity/tactical/enemies/crOrcPackleader.nut`
  - `scripts/entity/tactical/enemies/crOrcPillager.nut`
  - `scripts/entity/tactical/enemies/crOrcVanguard.nut`


-----------------------------------------------------------------------------------------------------

## 8.3.11

- Some renamings - Breaky
  - `mod_sellswords/hooks/skills/actives/legend_unleash_animal_skill.nut`

- Revert my hook since it seems to causse crashes - Breaky
  - `mod_sellswords/hooks/entity/tactical/actor.nut`


-----------------------------------------------------------------------------------------------------

## 8.3.10

- Call original on #onAfterUpdate so the aoo logic from legends can be followed - Breaky
  - `mod_sellswords/hooks/skills/actives/zombie_bite.nut`

- Make sure #onMovementInZoneOfControl and #onAttackOfOpportunity these call the original instead of fully overwriting it because of the reach advantage logic - Breaky
  - `mod_sellswords/hooks/entity/tactical/actor.nut`

- Fix Forest Avatar becoming immortal - Breaky
  - `scripts/entity/tactical/enemies/dryad_lindy_tail.nut`

- Fix these so the split man/chop logic doesn't invert itself due to legends changes - Breaky
  - `scripts/items/weapons/named/cr_named_orc_axe_infantry.nut`
  - `mod_sellswords/hooks/items/weapons/greenskins/legend_meat_hacker.nut`
  - `mod_sellswords/hooks/skills/actives/chop.nut`
  - `mod_sellswords/hooks/skills/actives/split_man.nut`

- Do not overwrite perk tree lists, extend them instead - chopeks
  - `mod_sellswords/hooks/config/z_perks_tree_magic.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_class.nut`


-----------------------------------------------------------------------------------------------------

## 8.3.9

- Update grand slam tooltip to be clearer - Breaky
  - `mod_sellswords/config/strings.nut`

- Update hold the line tooltip so it reflects the ssu changes - Breaky
  - `mod_sellswords/hooks/config/strings.nut`

- Added new perma effect for redback sequence as legends perk was removed - chopeks
  - `scripts/skills/effects/cr_redback_potion_effect.nut`

- Changed removed legends web perk to new redback potion effect that grants same - chopeks
  - `mod_sellswords/config/sequence_logic.nut`
  - `scripts/items/misc/anatomists/redback_sequence_item.nut`

- Hooked the Legends version of Raise Undead to match the vanilla skill
  - `mod_sellswords/hooks/skills/actives/legend_raise_undead_skill.nut`

- Removed all the Dog tree perks from Dryad Tamer
  - `scripts/skills/backgrounds/ssu_dryad_tamer_background.nut`

- Removed temporary spawning fix, we handle that properly in legends now - chopeks
  - `mod_sellswords/hooks/config/world_entity_common.nut`


-----------------------------------------------------------------------------------------------------

## 8.3.8

- Fix background perks and  - Breaky
  - `mod_sellswords/hooks/skills/backgrounds/adventurous_noble_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/disowned_noble_background.nut`
  - `mod_sellswords/config/z_background_perks.nut`


-----------------------------------------------------------------------------------------------------

## 8.3.7

- Fix duelist and grandslam interraction - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_duelist.nut`


-----------------------------------------------------------------------------------------------------

## 8.3.6

- Remove instances of mark target to use legends instead - Breaky
  - `mod_sellswords/hooks/config/strings.nut`
  - `mod_sellswords/hooks/skills/actives/legend_mark_target_skill.nut`
  - `mod_sellswords/hooks/skills/effects/legend_marked_target.nut`

- Duelist got double bonuses from grandslam - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_duelist.nut`

- Deleted as it's not needed and creates mod incompatibilities - Breaky
  - `mod_sellswords/config/ammo_types.nut`

- Change the crafting reqs to use the new masterwork items - Breaky
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/chest/legend_lindwurm_armor_blueprint.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/chest/legend_mountain_armor_blueprint.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/chest/legend_skin_armor_blueprint.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/helmet/legend_mountain_helmet_layered_blueprint.nut`

- Add masterwork items to be droppable from legendary locations - Breaky
  - `mod_sellswords/hooks/entity/world/locations/legendary/black_monolith_location.nut`
  - `mod_sellswords/hooks/entity/world/locations/legendary/unique_goblin_city_location.nut`

- These fellas will now drop masterwork items - Breaky
  - `scripts/entity/tactical/enemies/crDeathknight.nut`
  - `scripts/entity/tactical/enemies/crOrcPackleader.nut`
  - `scripts/entity/tactical/enemies/crOrcWarlock.nut`

- https://github.com/EmoUsedHM01/Sellswords-Updated/pull/13
  - `scripts/skills/effects/cr_smackdown_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_knockback_prepared_effect.nut`


-----------------------------------------------------------------------------------------------------

## 8.3.5

- Should be not actor null here - Breaky
  - `mod_sellswords/hooks/config/tactical_entity_common.nut`

- Check for null weapon should be first - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_duelist.nut`

- Updated Reach Advantage tooltip
  - `mod_sellswords/config/strings.nut`


-----------------------------------------------------------------------------------------------------

## 8.3.4

- Update tooltip if you have Grandslam - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_duelist.nut`

- Fix a typo - Breaky
  - `scripts/skills/backgrounds/necro_skeledog.nut`

- Fix holy flame not working - Breaky
  - `mod_sellswords/hooks/config/tactical_entity_common.nut`

- Fixed treasure list to use correct scripts
  - `scripts/entity/world/locations/crbandit_camp_location.nut`

- Refactor this to avoid crashes - Breaky
  - `mod_sellswords/hooks/skills/actives/legend_piercing_bolt_skill.nut`

- Fix this not applying killer - Breaky
  - `mod_sellswords/hooks/skills/effects/bleeding_effect.nut`

- Remove the unactivated tooltips that legends adds - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_legend_muscularity.nut`


-----------------------------------------------------------------------------------------------------

## 8.3.3

- Updated the two buggy background perks - Breaky
  - `mod_sellswords/config/z_background_perks.nut`

- Update stunned effect in accordance to the steel brow changes - Breaky
  - `mod_sellswords/hooks/skills/effects/stunned_effect.nut`


-----------------------------------------------------------------------------------------------------

## 8.3.2

- Updated function calls to reflect new Legends changes
  - `mod_sellswords/hooks/skills/actives/chop.nut`
  - `mod_sellswords/hooks/skills/actives/split_man.nut`
  - `mod_sellswords/hooks/skills/effects/legend_coordinating_volleys.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_muscularity.nut`

- Updated the Use function to match the new Legends variables
  - `mod_sellswords/hooks/skills/actives/recover_skill.nut`


-----------------------------------------------------------------------------------------------------

## 8.3.1

- Temporary spawn fix until Legends gets updated - Chopeks
  - `mod_sellswords/hooks/config/world_entity_common.nut`

- Updated nomenclature to the new Legends systems - Chopeks
  - `mod_sellswords/config/sequence_logic.nut`
  - `scripts/entity/tactical/undead_player.nut`

- Removed duplicate entry - Chopeks
  - `mod_sellswords/config/z_spawnlist_chiruunit.nut`


-----------------------------------------------------------------------------------------------------

## 8.3.0

- Renamings for legends 19.0.0 - Breaky
  - `mod_sellswords/config/z_background_perks.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_always_use.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_attack_bow.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_attack_default.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_attack_knock_out.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_attack_split.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_attack_splitshield.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_attack_swing.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_attack_throw_net.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_boost_morale.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_break_free.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_rally.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_throw_bomb.nut`
  - `mod_sellswords/hooks/ai/tactical/behaviors/ai_warcry.nut`
  - `mod_sellswords/hooks/config/strings.nut`
  - `mod_sellswords/hooks/config/world_entity_common.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`
  - `mod_sellswords/hooks/contracts/contracts/legend_deliver_money_contract.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/accessories/legend_dog_blueprint.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/accessories/legend_hound_blueprint.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/chest/legend_lindwurm_armor_blueprint.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/chest/legend_mountain_armor_blueprint.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/chest/legend_skin_armor_blueprint.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/helmet/legend_mountain_helmet_layered_blueprint.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/food/legend_bread_blueprint.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/bandit_raider.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_bandit_warlord.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_elite.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_stollwurm.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_stollwurm_tail.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_warlord.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_betrayer.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_boss.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_champion.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_chosen.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/gunner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/hedge_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_archer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_archer_low.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_billman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_crossbow.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_footman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_infantry.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_leader.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_leader_low.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_longbow.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_pikeman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_slayer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_spearman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_free_company_spearman_low.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_noble_slinger.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_farmhand.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_miner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_monk.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_poacher.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_squire.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_woodsman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_greatsword.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_sergeant.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/oathbringer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/swordmaster.nut`
  - `mod_sellswords/hooks/entity/world/entity_manager.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/fletcher_building.nut`
  - `mod_sellswords/hooks/hook_food_blueprints.nut`
  - `mod_sellswords/hooks/hook_utilities_blueprints.nut`
  - `mod_sellswords/hooks/hooks_enemies.nut`
  - `mod_sellswords/hooks/hooks_humans.nut`
  - `mod_sellswords/hooks/items/accessory/legend_accessory_dog.nut`
  - `mod_sellswords/hooks/items/weapons/greenskins/legend_skullsmasher.nut`
  - `mod_sellswords/hooks/items/weapons/legend_slingstaff.nut`
  - `mod_sellswords/hooks/items/weapons/named/legend_named_heavy_southern_mace.nut`
  - `mod_sellswords/hooks/items/weapons/named/legend_named_longsword.nut`
  - `mod_sellswords/hooks/items/weapons/named/named_longsword.nut`
  - `mod_sellswords/hooks/items/weapons/named/named_orc_flail_2h.nut -> mod_sellswords/hooks/items/weapons/named/legend_named_orc_flail_2h.nut`
  - `mod_sellswords/hooks/scenarios/world/legends_noble_scenario.nut`
  - `mod_sellswords/hooks/skills/actives/legend_bandage.nut -> legend_bandage_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_chain_lightning.nut -> legend_chain_lightning_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_choke.nut -> legend_choke_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_climb.nut -> legend_climb_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_coordinated_volleys.nut -> legend_coordinated_volleys_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_demon_hound_bite.nut -> legend_demon_hound_bite_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_dog_master.nut -> legend_dog_master_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_en_garde.nut -> legend_en_garde_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_evasion.nut -> legend_evasion_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_field_repairs.nut -> legend_field_repairs_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_field_treats.nut -> legend_field_treats_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_field_triage.nut -> legend_field_triage_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_grapple.nut -> legend_grapple_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_gruesome_feast.nut -> legend_gruesome_feast_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_incoming.nut -> legend_incoming_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_leap.nut -> legend_leap_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_mark_target.nut -> legend_mark_target_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_piercing_bolt.nut -> legend_piercing_bolt_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_prepare_knockback_skill.nut.nut`
  - `mod_sellswords/hooks/skills/actives/legend_puncture_parry_dagger.nut -> legend_puncture_parry_dagger_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_redback_puncture.nut -> legend_redback_puncture_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_safeguard.nut -> legend_safeguard_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_staff_bash.nut -> legend_staff_bash_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_staff_knock_out.nut -> legend_staff_knock_out_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_unleash_animal.nut -> legend_unleash_animal_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_unleash_bear.nut -> legend_unleash_bear_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_voulge_cleave.nut -> legend_voulge_cleave_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_voulge_decapitate.nut -> legend_voulge_decapitate_skill.nut`
  - `mod_sellswords/hooks/skills/actives/recover_skill.nut`
  - `mod_sellswords/hooks/skills/actives/sprint_skill_3.nut -> mod_sellswords/hooks/skills/actives/legend_sprint_skill_3.nut`
  - `mod_sellswords/hooks/skills/actives/sprint_skill_5.nut -> mod_sellswords/hooks/skills/actives/legend_sprint_skill_5.nut`
  - `mod_sellswords/hooks/skills/actives/zombie_bite.nut`
  - `mod_sellswords/hooks/skills/backgrounds/anatomist_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_donkey_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/wildwoman_background.nut`
  - `mod_sellswords/hooks/skills/effects/debilitating_attack_effect.nut`
  - `mod_sellswords/hooks/skills/effects/disintegrating_effect.nut -> legend_disintegrating_effect.nul`
  - `mod_sellswords/hooks/skills/effects/legend_zombie_poison.nut -> legend_zombie_poison_effect.nut`
  - `mod_sellswords/hooks/skills/effects/return_favor_effect.nut -> mod_sellswords/hooks/skills/effects/legend_return_favor_effect.nut`
  - `mod_sellswords/hooks/skills/effects/riposte_effect.nut`
  - `mod_sellswords/hooks/skills/effects/stunned_effect.nut`
  - `mod_sellswords/hooks/skills/perks/perk_debilitate.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_athlete.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_smackdown.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_tumble.nut`
  - `mod_sellswords/hooks/skills/perks/perk_lookout.nut -> mod_sellswords/hooks/skills/perks/perk_legend_lookout.nut`
  - `mod_sellswords/hooks/skills/perks/perk_mastery_fist.nut -> mod_sellswords/hooks/skills/perks/perk_legend_mastery_fist.nut`
  - `mod_sellswords/hooks/skills/perks/perk_rebound.nut`
  - `mod_sellswords/hooks/skills/perks/perk_slaughterer.nut -> mod_sellswords/hooks/skills/perks/perk_legend_slaughterer.nut`
  - `mod_sellswords/hooks/skills/racial/mummy_racial.nut -> mod_sellswords/hooks/skills/racial/legend_mummy_racial.nut`
  - `mod_sellswords/hooks/skills/traits/necromancer_trait.nut -> legend_necromancer_trait.nut`
  - `mod_sellswords/hooks/states/world_state.nut`
  - `mod_sellswords/hooks/hooks_drink_skills.nut`
  - `mod_sellswords/hooks/hooks_enemies.nut`
  - `mod_sellswords/hooks_ptr/config/perks_tree_special.nut`
  - `mod_sellswords/hooks_ptr/config/z_perks_tree_traits.nut`
  - `mod_sellswords/hooks_ptr/skills/backgrounds/legend_lonewolf_background.nut`
  - `mod_sellswords/hooks_ptr/skills/effects/ptr_take_aim_effect.nut`
  - `scripts/!mods_preload/mod_sellswords.nut`
  - `scripts/config/a_sellswords_character_names.nut -> mod_sellswords/config/a_sellswords_character_names.nut`
  - `scripts/config/a_sellswords_global.nut`
  - `scripts/config/a_sellswords_global.nut -> mod_sellswords/config/a_sellswords_global.nut`
  - `scripts/config/a_sellswords_spawn_troops_.nut -> mod_sellswords/config/a_sellswords_spawn_troops_.nut`
  - `scripts/config/necro_item_types.nut -> mod_sellswords/config/necro_item_types.nut`
  - `scripts/config/necro_loot.nut -> mod_sellswords/config/necro_loot.nut`
  - `scripts/config/spawnlist_bandits.nut -> mod_sellswords/config/spawnlist_bandits.nut`
  - `scripts/config/spawnlist_barbarians.nut -> mod_sellswords/config/spawnlist_barbarians.nut`
  - `scripts/config/spawnlist_dryad.nut -> mod_sellswords/config/spawnlist_dryad.nut`
  - `scripts/config/spawnlist_goblins.nut -> mod_sellswords/config/spawnlist_goblins.nut`
  - `scripts/config/spawnlist_greenskin_invasion.nut -> mod_sellswords/config/spawnlist_greenskin_invasion.nut`
  - `scripts/config/spawnlist_nobles.nut -> mod_sellswords/config/spawnlist_nobles.nut`
  - `scripts/config/spawnlist_nomads.nut -> mod_sellswords/config/spawnlist_nomads.nut`
  - `scripts/config/spawnlist_orc.nut -> mod_sellswords/config/spawnlist_orc.nut`
  - `scripts/config/spawnlist_southern.nut -> mod_sellswords/config/spawnlist_southern.nut`
  - `scripts/config/spawnlist_zombies.nut -> mod_sellswords/config/spawnlist_zombies.nut`
  - `scripts/config/world_state_EA_hook.nut -> mod_sellswords/config/world_state_EA_hook.nut`
  - `scripts/config/z_background_perks.nut -> mod_sellswords/config/z_background_perks.nut`
  - `scripts/config/z_spawnlist_chiruunit.nut -> mod_sellswords/config/z_spawnlist_chiruunit.nut`
  - `scripts/config/z_spawnlist_enhancedunit.nut -> mod_sellswords/config/z_spawnlist_enhancedunit.nut`
  - `scripts/crafting/blueprints/banquet_blueprint.nut`
  - `scripts/crafting/blueprints/necro_human_body_blueprint.nut`
  - `scripts/crafting/blueprints/necro_human_bones_blueprint.nut`
  - `scripts/crafting/blueprints/salad_blueprint.nut`
  - `scripts/entity/tactical/boss_undead_player.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider00.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider01.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider02.nut`
  - `scripts/entity/tactical/enemies/crGoblinRider03.nut`
  - `scripts/entity/tactical/enemies/crGoblinwarrior.nut`
  - `scripts/entity/tactical/enemies/crZombieArbalester.nut`
  - `scripts/entity/tactical/enemies/crZombieBillman.nut`
  - `scripts/entity/tactical/enemies/crZombieFootman.nut`
  - `scripts/entity/tactical/enemies/crZombieZweihander.nut`
  - `scripts/entity/tactical/enemies/crZombieswordmaster.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_archer.nut`
  - `scripts/entity/tactical/enemies/dryad_unhold.nut`
  - `scripts/entity/tactical/enemies/dryad_wolf.nut`
  - `scripts/entity/tactical/enemies/ghost_praetorian_boss.nut`
  - `scripts/entity/tactical/enemies/ghost_praetorian_boss_fragment.nut`
  - `scripts/entity/tactical/ghost_player.nut`
  - `scripts/entity/tactical/humans/Solemner.nut`
  - `scripts/entity/tactical/humans/crArbalester_guest.nut`
  - `scripts/entity/tactical/humans/crBanditArbalester.nut`
  - `scripts/entity/tactical/humans/crBanditBillman.nut`
  - `scripts/entity/tactical/humans/crBanditFootman.nut`
  - `scripts/entity/tactical/humans/crBanditSergeant.nut`
  - `scripts/entity/tactical/humans/crBanditZweihander.nut`
  - `scripts/entity/tactical/humans/crBanditleaderwolf.nut`
  - `scripts/entity/tactical/humans/crBarbarianArbalester.nut`
  - `scripts/entity/tactical/humans/crBarbarianBillman.nut`
  - `scripts/entity/tactical/humans/crBarbarianChampionhigh.nut`
  - `scripts/entity/tactical/humans/crBarbarianFootman.nut`
  - `scripts/entity/tactical/humans/crBarbarianKing.nut`
  - `scripts/entity/tactical/humans/crBarbarianSergeant.nut`
  - `scripts/entity/tactical/humans/crBarbarianZerker_High.nut`
  - `scripts/entity/tactical/humans/crBarbarianZerker_Low.nut`
  - `scripts/entity/tactical/humans/crBarbarianZweihander.nut`
  - `scripts/entity/tactical/humans/crBarbblacksmith.nut`
  - `scripts/entity/tactical/humans/crBaron.nut`
  - `scripts/entity/tactical/humans/crBaron02.nut`
  - `scripts/entity/tactical/humans/crBillman_guest.nut`
  - `scripts/entity/tactical/humans/crConscript.nut`
  - `scripts/entity/tactical/humans/crDesperado.nut`
  - `scripts/entity/tactical/humans/crDesperado_High.nut`
  - `scripts/entity/tactical/humans/crFootman_guest.nut`
  - `scripts/entity/tactical/humans/crGuardsman.nut`
  - `scripts/entity/tactical/humans/crGuardsman_pol.nut`
  - `scripts/entity/tactical/humans/crHashshashin.nut`
  - `scripts/entity/tactical/humans/crHashshashin_High.nut`
  - `scripts/entity/tactical/humans/crHedgeKnight.nut`
  - `scripts/entity/tactical/humans/crHonoraryknight.nut`
  - `scripts/entity/tactical/humans/crImmortal.nut`
  - `scripts/entity/tactical/humans/crInfantry.nut`
  - `scripts/entity/tactical/humans/crKnight.nut`
  - `scripts/entity/tactical/humans/crKnight_guest.nut`
  - `scripts/entity/tactical/humans/crKnightcommander.nut`
  - `scripts/entity/tactical/humans/crLindwurm_slayer.nut`
  - `scripts/entity/tactical/humans/crMercenary.nut`
  - `scripts/entity/tactical/humans/crMercenaryranged.nut`
  - `scripts/entity/tactical/humans/crNomadArbalester.nut`
  - `scripts/entity/tactical/humans/crNomadBillman.nut`
  - `scripts/entity/tactical/humans/crNomadFootman.nut`
  - `scripts/entity/tactical/humans/crNomadSergeant.nut`
  - `scripts/entity/tactical/humans/crNomadZweihander.nut`
  - `scripts/entity/tactical/humans/crOathbringer.nut`
  - `scripts/entity/tactical/humans/crPaladin_guest.nut`
  - `scripts/entity/tactical/humans/crPeasantblacksmith.nut`
  - `scripts/entity/tactical/humans/crPeasantbutcher.nut`
  - `scripts/entity/tactical/humans/crPeasantgravedigger.nut`
  - `scripts/entity/tactical/humans/crPeasantherbalist.nut`
  - `scripts/entity/tactical/humans/crPeasantjuggler.nut`
  - `scripts/entity/tactical/humans/crPeasantkiller.nut`
  - `scripts/entity/tactical/humans/crPeasantminstrel.nut`
  - `scripts/entity/tactical/humans/crRetiredsoldierpol.nut`
  - `scripts/entity/tactical/humans/crSellsword.nut`
  - `scripts/entity/tactical/humans/crSellsword_Elite.nut`
  - `scripts/entity/tactical/humans/crSellsword_Polearm.nut`
  - `scripts/entity/tactical/humans/crSellsword_Tank.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Tank.nut`
  - `scripts/entity/tactical/humans/crSlayer.nut`
  - `scripts/entity/tactical/humans/crSquire.nut`
  - `scripts/entity/tactical/humans/crSquireFencer.nut`
  - `scripts/entity/tactical/humans/crSquire_guest.nut`
  - `scripts/entity/tactical/humans/crSquire_normal.nut`
  - `scripts/entity/tactical/humans/crZweihander_guest.nut`
  - `scripts/entity/tactical/necro_zombie_dog.nut`
  - `scripts/entity/tactical/undead_player.nut`
  - `scripts/hooks/config/faction_traits.nut -> mod_sellswords/hooks/config/faction_traits.nut`
  - `scripts/hooks/config/factions.nut -> mod_sellswords/hooks/config/factions.nut`
  - `scripts/hooks/config/strings.nut -> mod_sellswords/hooks/config/strings.nut`
  - `scripts/hooks/config/z_perks_tree_traits.nut -> mod_sellswords/hooks/config/z_perks_tree_traits.nut`
  - `scripts/items/misc/anatomist/lindwurm_sequence_item.nut`
  - `scripts/items/misc/anatomist/stollwurm_sequence_item.nut`
  - `scripts/items/spawns/zombie_dog.nut`
  - `scripts/items/supplies/banquet_item.nut`
  - `scripts/items/supplies/salad_item.nut`
  - `scripts/items/weapons/dryad/dryad_bow.nut`
  - `scripts/items/weapons/dryad/dryad_spear.nut`
  - `scripts/items/weapons/dryad/dryad_staff.nut`
  - `scripts/items/weapons/greenskins/cr_orc_staff.nut`
  - `scripts/items/weapons/named/named_fan_axe.nut`
  - `scripts/items/weapons/named/named_northern_sling.nut`
  - `scripts/items/weapons/named/named_staff.nut`
  - `scripts/scenarios/world/necro_lorekeeper_scenario.nut`
  - `scripts/scenarios/world/sellswords_scenario.nut`
  - `scripts/skills/actives/twincleavers_1.nut`
  - `scripts/skills/backgrounds/necro_ancient_auxiliary.nut`
  - `scripts/skills/backgrounds/necro_ancient_honour_guard.nut`
  - `scripts/skills/backgrounds/necro_ancient_legionary.nut`
  - `scripts/skills/backgrounds/necro_banshee.nut`
  - `scripts/skills/backgrounds/necro_embalmbed_priest.nut`
  - `scripts/skills/backgrounds/necro_embalmbed_slave.nut`
  - `scripts/skills/backgrounds/necro_embalmbed_soldier.nut`
  - `scripts/skills/backgrounds/necro_fallen_hero.nut`
  - `scripts/skills/backgrounds/necro_ghost.nut`
  - `scripts/skills/backgrounds/necro_skeledog.nut`
  - `scripts/skills/backgrounds/necro_zombie.nut`
  - `scripts/skills/backgrounds/ssu_dryad_archer_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_warrior_background.nut`
  - `scripts/skills/effects/crbone_plating_effect.nut`
  - `scripts/skills/perks/perk_mummy_cursed_body.nut`
  - `scripts/skills/perks/perk_summon_skeleton.nut`
  - `scripts/skills/perks/perk_summon_zombie.nut`
  - `scripts/states/world_state.nut`

- Fixed bad strings
  - `mod_sellswords/config/z_background_perks.nut`

- Updated to new Legend perk names
  - `mod_sellswords/hooks/skills/backgrounds/legend_donkey_background.nut`

- Fixed a null param getting pushed when it shouldn't be
  - `mod_sellswords/config/necro_loot.nut`


-----------------------------------------------------------------------------------------------------

## 8.2.9

- Attempt to fix lightning sword effect crashes - Breaky
  - `scripts/skills/effects/ssu_lightning_sword_effect.nut`

- Add missing ai config for ghost possess - Breaky
  - `mod_sellswords/config/ai.nut`

- `mod_sellswords/hooks/items/legend_armor/cloth/legend_knightly_robe.nut`
- `mod_sellswords/hooks/items/legend_armor/cloth/legend_tunic_noble.nut`
- `mod_sellswords/hooks/items/legend_armor/cloth/wanderers_coat.nut`
- `mod_sellswords/hooks/items/legend_armor/legendary/legend_skin_armor.nut`
- `mod_sellswords/hooks/items/shields/legendary/gilders_embrace_shield.nut`
- `mod_sellswords/hooks/items/weapons/ancient/bladed_pike.nut`
- `mod_sellswords/hooks/items/weapons/ancient/legend_fan_axe.nut`
- `mod_sellswords/hooks/items/weapons/barbarians/skull_hammer.nut`
- `mod_sellswords/hooks/items/weapons/flail.nut`
- `mod_sellswords/hooks/items/weapons/goedendag.nut`
- `mod_sellswords/hooks/items/weapons/greenskins/goblin_bow.nut`
- `mod_sellswords/hooks/items/weapons/greenskins/goblin_crossbow.nut`
- `mod_sellswords/hooks/items/weapons/greenskins/goblin_falchion.nut`
- `mod_sellswords/hooks/items/weapons/greenskins/goblin_heavy_bow.nut`
- `mod_sellswords/hooks/items/weapons/greenskins/goblin_spear.nut`
- `mod_sellswords/hooks/items/weapons/greenskins/goblin_spiked_balls.nut`
- `mod_sellswords/hooks/items/weapons/greenskins/goblin_staff.nut`
- `mod_sellswords/hooks/items/weapons/greenskins/legend_bone_carver.nut`
- `mod_sellswords/hooks/items/weapons/greenskins/legend_bough.nut`
- `mod_sellswords/hooks/items/weapons/greenskins/legend_limb_lopper.nut`
- `mod_sellswords/hooks/items/weapons/greenskins/legend_man_mangler.nut`
- `mod_sellswords/hooks/items/weapons/greenskins/legend_meat_hacker.nut`
- `mod_sellswords/hooks/items/weapons/greenskins/legend_skin_flayer.nut`
- `mod_sellswords/hooks/items/weapons/greenskins/orc_flail_2h.nut`
- `mod_sellswords/hooks/items/weapons/legend_battle_glaive.nut`
- `mod_sellswords/hooks/items/weapons/legend_chain.nut`
- `mod_sellswords/hooks/items/weapons/legend_estoc.nut`
- `mod_sellswords/hooks/items/weapons/legend_glaive.nut`
- `mod_sellswords/hooks/items/weapons/legend_halberd.nut`
- `mod_sellswords/hooks/items/weapons/legend_infantry_axe.nut`
- `mod_sellswords/hooks/items/weapons/legend_katar.nut`
- `mod_sellswords/hooks/items/weapons/legend_longsword.nut`
- `mod_sellswords/hooks/items/weapons/legend_military_goedendag.nut`
- `mod_sellswords/hooks/items/weapons/legend_military_voulge.nut`
- `mod_sellswords/hooks/items/weapons/legend_mystic_staff.nut`
- `mod_sellswords/hooks/items/weapons/legend_parrying_dagger.nut`
- `mod_sellswords/hooks/items/weapons/legend_ranged_flail.nut`
- `mod_sellswords/hooks/items/weapons/legend_reinforced_flail.nut`
- `mod_sellswords/hooks/items/weapons/legend_slingstaff.nut`
- `mod_sellswords/hooks/items/weapons/legend_staff.nut`
- `mod_sellswords/hooks/items/weapons/legend_staff_gnarled.nut`
- `mod_sellswords/hooks/items/weapons/legend_staff_vala.nut`
- `mod_sellswords/hooks/items/weapons/legend_swordstaff.nut`
- `mod_sellswords/hooks/items/weapons/legend_tipstaff.nut`
- `mod_sellswords/hooks/items/weapons/legend_voulge.nut`
- `mod_sellswords/hooks/items/weapons/legendary/lightbringer_sword.nut`
- `mod_sellswords/hooks/items/weapons/oriental/firelance.nut`
- `mod_sellswords/hooks/items/weapons/oriental/handgonne.nut`
- `mod_sellswords/hooks/items/weapons/oriental/heavy_southern_mace.nut`
- `mod_sellswords/hooks/items/weapons/oriental/polemace.nut`
- `mod_sellswords/hooks/items/weapons/oriental/qatal_dagger.nut`
- `mod_sellswords/hooks/items/weapons/oriental/swordlance.nut`
- `mod_sellswords/hooks/items/weapons/pike.nut`
- `mod_sellswords/hooks/items/weapons/polehammer.nut`
- `mod_sellswords/hooks/items/weapons/reinforced_wooden_flail.nut`
- `mod_sellswords/hooks/items/weapons/spetum.nut`
- `mod_sellswords/hooks/items/weapons/two_handed_flail.nut`
- `mod_sellswords/hooks/items/weapons/two_handed_wooden_flail.nut`
- `mod_sellswords/hooks/items/weapons/two_handed_wooden_hammer.nut`
- `mod_sellswords/hooks/items/weapons/warbrand.nut`
- `mod_sellswords/hooks/skills/effects/disintegrating_effect.nut`

Add ; to each original create function call for these files - Breaky

- Add Necro's additional killer is null check for sequence logic - Breaky
  - `mod_sellswords/config/sequence_logic.nut`

- Irresistible Impulse effect will show up as a status and have an expanded tooltip - Breaky
  - `scripts/skills/effects/adrenaline_consequntial_effect.nut`

- Add some Necro fixes to perks that unlock additional perks - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_adrenalin.nut`
  - `mod_sellswords/hooks/skills/perks/perk_footwork.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_evasion.nut`
  - `mod_sellswords/hooks/skills/perks/perk_rotation.nut`

- Fix a small issue - Breaky
  - `mod_sellswords/hooks/skills/effects/acid_effect.nut`

- Add Necro's fix for Danse Macabre - Breaky
  - `scripts/skills/actives/mod_raise_all_undead.nut`

- Make the skill only do 1 attack when not on your turn to prevent ai flee errors - Breaky
  - `scripts/skills/actives/twinaxes_1.nut`

- Integrate necro's fixes for crmeleeskill - Breaky
  - `scripts/skills/effects/crmeleeskill_effect.nut`
  - `scripts/skills/perks/perk_crmeleeskill.nut`


-----------------------------------------------------------------------------------------------------

## 8.2.8

- Added missing howl icons - Chopeks
  - `gfx/skills/active_22.png`
  - `gfx/skills/active_22_sw.png`

- Fixed ai_ghost_possess to be a behaviour instead of an agent - Breaky
  - `scripts/ai/tactical/agents/ai_ghost_possess.nut`
  - `scripts/ai/tactical/behaviors/ai_ghost_possess.nut`

- Removed legends monsters from hooked fav perk check, used the original instead - Chopeks
  - `mod_sellswords/hooks/config/z_legends_fav_enemies.nut`

- Capitalized an orc warlock title - Breaky
  - `scripts/config/a_sellswords_character_names.nut`


-----------------------------------------------------------------------------------------------------

## 8.2.7

- Minor adjustment to Skullsplitter - Breaky
  - `mod_sellswords/config/strings.nut`

- Fix so it properly counts kills - Breaky
  - `mod_sellswords/hooks/config/z_legends_fav_enemies.nut`

- Add a check on added, to prevent save game stopping not load - Breaky
  - `mod_sellswords/hooks/skills/effects/acid_effect.nut`

- Make the orc warlock staff droppable - Breaky
  - `scripts/items/weapons/greenskins/cr_orc_staff.nut`

- Revert a previous change as it bugs out on every fight - Breaky
  - `scripts/skills/actives/mod_raise_all_undead.nut`

- Add a proper return I missed previously and adjust damage according to tooltip - Breaky
  - `scripts/skills/actives/twinaxes_1.nut`

- Adjust the corpse tooltip - Breaky
  - `scripts/entity/tactical/enemies/crOrcWarlock.nut`

- Add missing ai file for ghost possession - Breaky
  - `scripts/ai/tactical/agents/ai_ghost_possess.nut`


-----------------------------------------------------------------------------------------------------

## 8.2.6

- Fix acid flask crash - Breaky
  - `mod_sellswords/hooks/skills/actives/throw_acid_flask.nut`
  - `mod_sellswords/hooks/skills/actives/throw_acid_flask_02.nut`

- Add checks for null entity on combat ends - Breaky
  - `scripts/skills/actives/mod_raise_all_undead.nut`

- Add check if entity is alive, to prevent a crash on combat end - Breaky
  - `scripts/skills/actives/twinaxes_1.nut`

- Ghost backgrounds will no longer be afraid of the dark - Breaky
  - `scripts/skills/backgrounds/necro_banshee.nut`
  - `scripts/skills/backgrounds/necro_ghost.nut`

- Fix holy water not applying it's effect - Breaky
  - `mod_sellswords/hooks/skills/actives/throw_holy_water.nut`

- Shorten the tooltips of alchemist follower a bit so they don't overflow - Breaky
  - `mod_sellswords/hooks/retinue/followers/alchemist_follower.nut`


-----------------------------------------------------------------------------------------------------

## 8.2.5

- Updated the tooltip to match the effect
  - `scripts/items/misc/anatomist/orc_sequence_item.nut`

- Fixed poison not applying on Cutting damage type
  - `mod_sellswords/hooks/skills/effects/serpent_potion_effect.nut`

- Fix zerker low to get the proper named twin axes\cleavers - Breaky
  - `scripts/entity/tactical/humans/crBarbarianZerker_Low.nut`

- Fix Unhold Gutter to not be double grippable
  - `scripts/items/weapons/greenskins/cr_orc_sword.nut`

- Add greatslash hook and replace orc sword from bunt to great bunt (basically great slash so it uses the proper mastery) - Breaky
  - `mod_sellswords/hooks/skills/actives/legend_great_slash.nut`
  - `scripts/items/weapons/named/cr_named_orc_sword_2h.nut`
  - `mod_sellswords/hooks/items/weapons/greenskins/legend_man_mangler.nut`

- Properly add the skill for Stollwurm Acid Flask - Breaky
  - `scripts/items/tools/acid_flask_item_02.nut`

- Fix an issue with Librarian fight Flying Skulls not exploding - Breaky
  - `mod_sellswords/hooks/entity/tactical/enemies/flying_skull.nut`

- Fix an issue with the Grandslam perk description, incorrectly stating it gives 20% more armor penetration to Throwing Weapons - Breaky
  - `mod_sellswords/config/strings.nut`


-----------------------------------------------------------------------------------------------------

## 8.2.4

- Add check if tile is not null - Breaky
  - `scripts/entity/tactical/enemies/dryad_enemy_archer.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_boss.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_grunt.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_shaman.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_tamer.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_warrior.nut`

- Attempt to fix audacious charge killing the target related crash - Breaky
  - `scripts/skills/actives/zcr_charge.nut`

- Add anatomist potions drop to the 5 orcs introduced by SSU - Breaky
  - `scripts/entity/tactical/enemies/crOrcGrunt.nut`
  - `scripts/entity/tactical/enemies/crOrcPackleader.nut`
  - `scripts/entity/tactical/enemies/crOrcPillager.nut`
  - `scripts/entity/tactical/enemies/crOrcVanguard.nut`
  - `scripts/entity/tactical/enemies/crOrcWarlock.nut`

- Added a null check on arrows and javelins
  - `scripts/entity/tactical/enemies/crOrcWarlock.nut`


-----------------------------------------------------------------------------------------------------

## 8.2.3

- Added an empty tile check for the ghost teleport and fragment spawns
  - `scripts/ai/tactical/behaviors/ai_ghost_passive_teleport.nut`
  - `scripts/ai/tactical/behaviors/ai_spawn_ghost_fragment.nut`

- Fixed having the wrong base tooltip and bad bw icon
  - `scripts/skills/actives/ssu_ghost_spear_strike.nut`

- Fixed orc 1h sword to be double grippable - Breaky
  - `scripts/items/weapons/greenskins/cr_orc_sword.nut`
  - `scripts/items/weapons/named/cr_named_orc_sword_1h.nut`

- Fixed minstrel background to get daze instead of mage daze when running Specialist Skills Rework - Breaky
  - `mod_sellswords/config/z_background_perks.nut`

- Remove redundant overlay effect - Breaky
  - `hooks/skills/effects/legend_drums_of_life_effect.nut`
  - `hooks/skills/effects/legend_drums_of_war_effect.nut`

- Fix staggered applying outside of combat - Breaky
  - `hooks/skills/effects/staggered_effect.nut`


-----------------------------------------------------------------------------------------------------

## 8.2.2

- Just some minor tweaks
  - `mod_sellswords/hooks/skills/actives/raise_undead.nut`
  - `scripts/skills/actives/mod_raise_all_undead.nut`

- Cleaned up the code to account for edge cases
  - `mod_sellswords/hooks/skills/traits/legend_fleshless_trait.nut`

- Added a clause for zombie bite to prevent edge cases
  - `mod_sellswords/hooks/skills/traits/legend_rotten_flesh_trait.nut`

- Fixed the alignment issues
  - `brushes/chiru_orcs.brush`
  - `gfx/chiru_orcs.png`


-----------------------------------------------------------------------------------------------------

## 8.2.1

- Updated the inputs for the tile calculations
  - `scripts/ai/tactical/behaviors/mod_ai_flying_skulls_player.nut`

- Updated to the vanilla versions
  - `gfx/skills/active_213.png`
  - `gfx/skills/active_213_sw.png`

- Fixed the ability to raise bros that are struck down instead of killed
  - `scripts/entity/tactical/undead_player.nut`

- Added tooltips to undead actives
  - `mod_sellswords/hooks/skills/actives/legend_possession_skill.nut`
  - `mod_sellswords/hooks/skills/actives/raise_undead.nut`


-----------------------------------------------------------------------------------------------------

## 8.2.0

- Update #attachPerks because bros with custom perk trees from events weren't receiving perks added by SSU - Breaky
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`

- Updated the hiring roster for the Dryad Origin
  - `scripts/scenarios/world/ssu_dryad_scenario.nut`

- Added a random level variation
  - `scripts/skills/backgrounds/crsellsword_background.nut`

- Added a Warden perk icon that actually looks like the Warden
  - `gfx/ui/perks/legend_vala_warden.png`
  - `gfx/ui/perks/legend_vala_warden_sw.png`

- Updated Spiritual Bond visuals too
  - `gfx/ui/perks/legend_vala_spiritual_bond.png`
  - `gfx/ui/perks/legend_vala_spiritual_bond_sw.png`

- Added the gfx for Kriegsgeist stuff
  - `brushes/chiru_weapons.brush`
  - `brushes/sellswords.brush`
  - `gfx/chiru_weapons.png`
  - `gfx/sellswords.png`
  - `gfx/skills/ssu_ghost_spear_jab.png`
  - `gfx/skills/ssu_ghost_spear_jab_sw.png`
  - `gfx/skills/ssu_ghost_spear_reap.png`
  - `gfx/skills/ssu_ghost_spear_reap_sw.png`
  - `gfx/skills/ssu_ghost_spear_strike.png`
  - `gfx/skills/ssu_ghost_spear_strike_sw.png`
  - `gfx/ui/items/weapons/melee/ssu_ghost_spear.png`
  - `gfx/ui/items/weapons/melee/ssu_ghost_spear_70x70.png`

- Added the Kriegsgeist stuff
  - `mod_sellswords/hooks/ai/tactical/behaivors/ai_always_use.nut`
  - `mod_sellswords/hooks/ai/tactical/behaivors/ai_attack_default.nut`
  - `scripts/ai/tactical/agents/ghost_fragment_agent.nut`
  - `scripts/ai/tactical/agents/ghost_praetorian_boss_agent.nut`
  - `scripts/ai/tactical/behaviors/ai_ghost_passive_teleport.nut`
  - `scripts/ai/tactical/behaviors/ai_ghost_teleport.nut`
  - `scripts/ai/tactical/behaviors/ai_spawn_ghost_fragment.nut`
  - `scripts/entity/tactical/enemies/ghost_praetorian_boss.nut`
  - `scripts/entity/tactical/enemies/ghost_praetorian_boss_fragment.nut`
  - `scripts/events/events/kriegsgeist_castle_enter_event.nut`
  - `scripts/items/weapons/special/ssu_legendary_spear.nut`
  - `scripts/skills/actives/ghost_collect_fragment_skill.nut`
  - `scripts/skills/actives/ghost_teleport_skill.nut`
  - `scripts/skills/actives/ssu_ghost_spear_strike.nut`
  - `scripts/skills/racial/ghastly_touch_racial.nut`
  - `scripts/skills/racial/ghost_boss_stats_changer.nut`
  - `scripts/skills/racial/ghost_knight_boss_racial.nut`

- Added the new Undead update
  - `brushes/ssu_undead_entities.brush -> .../brushes/necro_entities.brush`
  - `gfx/ssu_undead_entities.png -> .../gfx/necro_entities.png`
  - `gfx/skills/active_101.png`
  - `gfx/skills/active_101_sw.png`
  - `gfx/skills/active_213.png`
  - `gfx/skills/active_213_sw.png`
  - `gfx/skills/active_26.png`
  - `gfx/skills/active_26_sw.png`
  - `gfx/skills/active_41.png`
  - `gfx/skills/active_41_sw.png`
  - `gfx/skills/active_42.png`
  - `gfx/skills/active_42_sw.png`
  - `gfx/skills/active_69.png`
  - `gfx/skills/active_69_sw.png`
  - `gfx/skills/active_99.png`
  - `gfx/skills/active_99_sw.png`
  - `gfx/skills/active_banshee.png`
  - `gfx/skills/active_banshee_sw.png`
  - `gfx/skills/active_ghost_phase.png`
  - `gfx/skills/active_ghost_phase_sw.png`
  - `gfx/skills/active_ghost_possess.png`
  - `gfx/skills/active_ghost_possess_sw.png`
  - `gfx/skills/active_summon_skeleton.png`
  - `gfx/skills/active_summon_skeleton_sw.png`
  - `gfx/skills/active_summon_zombie.png`
  - `gfx/skills/active_summon_zombie_dog.png`
  - `gfx/skills/active_summon_zombie_dog_sw.png`
  - `gfx/skills/active_summon_zombie_sw.png`
  - `gfx/skills/skull_spawn_effect.png`
  - `gfx/ui/backgrounds/background_ancient_auxiliary.png`
  - `gfx/ui/backgrounds/background_ancient_honour_guard.png`
  - `gfx/ui/backgrounds/background_ancient_legionary.png`
  - `gfx/ui/backgrounds/background_banshee.png`
  - `gfx/ui/backgrounds/background_embalmbed_priest.png`
  - `gfx/ui/backgrounds/background_embalmbed_slave.png`
  - `gfx/ui/backgrounds/background_embalmbed_soldier.png`
  - `gfx/ui/backgrounds/background_fallen_hero.png`
  - `gfx/ui/backgrounds/background_ghost.png`
  - `gfx/ui/backgrounds/background_lorekeeper.png`
  - `gfx/ui/backgrounds/background_skeledog.png`
  - `gfx/ui/backgrounds/background_vampire.png`
  - `gfx/ui/backgrounds/background_zombie.png`
  - `gfx/ui/injury/injury_permanent_icon_headless.png`
  - `gfx/ui/items/legend_armor/icon_ancient_lich_attire.png`
  - `gfx/ui/items/legend_armor/icon_necro_embalmbed_priest_body.png`
  - `gfx/ui/items/legend_armor/icon_necro_embalmbed_soldier_body.png`
  - `gfx/ui/items/legend_armor/inventory_ancient_lich_attire.png`
  - `gfx/ui/items/legend_armor/inventory_necro_embalmbed_priest_body.png`
  - `gfx/ui/items/legend_armor/inventory_necro_embalmbed_soldier_body.png`
  - `gfx/ui/items/legend_helmets/inventory_ancient_lich_headpiece.png`
  - `gfx/ui/items/supplies/necro_dog.png`
  - `gfx/ui/items/tools/ancient_lich_book.png`
  - `gfx/ui/items/tools/ancient_lich_book_70x70.png`
  - `gfx/ui/perks/perk_ancient_knowledge.png`
  - `gfx/ui/perks/perk_ancient_knowledge_sw.png`
  - `gfx/ui/perks/perk_ghost_ghastly_touch.png`
  - `gfx/ui/perks/perk_ghost_ghastly_touch_sw.png`
  - `gfx/ui/perks/perk_ghost_phase.png`
  - `gfx/ui/perks/perk_ghost_phase_sw.png`
  - `gfx/ui/perks/perk_ghost_vanish.png`
  - `gfx/ui/perks/perk_ghost_vanish_sw.png`
  - `gfx/ui/perks/perk_insect_breath.png`
  - `gfx/ui/perks/perk_insect_breath_sw.png`
  - `gfx/ui/perks/perk_mummy_cursed_body.png`
  - `gfx/ui/perks/perk_mummy_cursed_body_sw.png`
  - `gfx/ui/perks/perk_skeleton_harden_bone.png`
  - `gfx/ui/perks/perk_skeleton_harden_bone_sw.png`
  - `gfx/ui/perks/perk_skeleton_reconstruction.png`
  - `gfx/ui/perks/perk_skeleton_reconstruction_sw.png`
  - `gfx/ui/perks/perk_summon_skeleton.png`
  - `gfx/ui/perks/perk_summon_skeleton_sw.png`
  - `gfx/ui/perks/perk_summon_zombie.png`
  - `gfx/ui/perks/perk_summon_zombie_dog.png`
  - `gfx/ui/perks/perk_summon_zombie_dog_sw.png`
  - `gfx/ui/perks/perk_summon_zombie_sw.png`
  - `gfx/ui/perks/perk_zombie_fallen_hero.png`
  - `gfx/ui/perks/perk_zombie_fallen_hero_sw.png`
  - `gfx/ui/perks/perk_zombie_feasting_bite.png`
  - `gfx/ui/perks/perk_zombie_feasting_bite_sw.png`
  - `gfx/ui/perks/perk_zombie_undying.png`
  - `gfx/ui/perks/perk_zombie_undying_sw.png`
  - `gfx/ui/racial/racial_ghost.png`
  - `gfx/ui/racial/racial_vampire.png`
  - `gfx/ui/traits/necro_fleshless.png`
  - `gfx/ui/traits/necro_rotten_flesh.png`
  - `mod_sellswords/config/necro_armors.nut`
  - `mod_sellswords/config/necro_consts.nut`
  - `mod_sellswords/config/necro_item_types.nut`
  - `mod_sellswords/config/necro_loot.nut`
  - `mod_sellswords/config/necro_perk_defs.nut`
  - `mod_sellswords/config/necro_perk_trees.nut`
  - `mod_sellswords/hooks/config/strings.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/flying_skull.nut`
  - `mod_sellswords/hooks/entity/tactical/legend_skeleton.nut`
  - `mod_sellswords/hooks/entity/tactical/legend_zombie.nut`
  - `mod_sellswords/hooks/entity/tactical/tactical_entity_manager.nut`
  - `mod_sellswords/hooks/entity/world/locations/legendary/sunken_library_location.nut`
  - `mod_sellswords/hooks/skills/active/ghastly_touch.nut`
  - `mod_sellswords/hooks/skills/active/horrific_scream.nut`
  - `mod_sellswords/hooks/skills/active/legend_chain_lightning.nut`
  - `mod_sellswords/hooks/skills/active/legend_demon_hound_bite.nut`
  - `mod_sellswords/hooks/skills/active/legend_miasma_skill.nut`
  - `mod_sellswords/hooks/skills/active/miasma_skill.nut`
  - `mod_sellswords/hooks/skills/active/raise_undead.nut`
  - `mod_sellswords/hooks/skills/active/zombie_bite.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_preserver_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_puppet_master_background.nut`
  - `mod_sellswords/hooks/skills/racial/ghost_racial.nut`
  - `mod_sellswords/hooks/skills/racial/mummy_racial.nut`
  - `mod_sellswords/hooks/skills/racial/skeleton_racial.nut`
  - `mod_sellswords/hooks/skills/racial/vampire_racial.nut`
  - `mod_sellswords/hooks/skills/traits/legend_fleshless_trait.nut`
  - `mod_sellswords/hooks/skills/traits/legend_rotten_flesh_trait.nut`
  - `mod_sellswords/hooks/skills/traits/necromancer_trait.nut`
  - `scripts/ai/tactical/behaviors/mod_ai_flying_skulls_player.nut`
  - `scripts/crafting/blueprints/necro_dog_body_blueprint.nut`
  - `scripts/crafting/blueprints/necro_dog_body_blueprint2.nut`
  - `scripts/crafting/blueprints/necro_human_body_blueprint.nut`
  - `scripts/crafting/blueprints/necro_human_bones_blueprint.nut`
  - `scripts/crafting/blueprints/necro_skeleton_potion_blueprint.nut`
  - `scripts/crafting/blueprints/necro_zombie_potion_blueprint.nut`
  - `scripts/entity/tactical/boss_undead_player.nut`
  - `scripts/entity/tactical/ghost_player.nut`
  - `scripts/entity/tactical/necro_zombie_dog.nut`
  - `scripts/entity/tactical/undead_player.nut`
  - `scripts/events/events/dlc6/location/sunken_library_necro_event.nut`
  - `scripts/events/events/necro_lorekeeper_intro_event.nut`
  - `scripts/events/events/necro_recruit_undead_event.nut`
  - `scripts/items/legend_armor/cloak/necro_embalmbed_soldier_body.nut`
  - `scripts/items/legend_armor/cloak/necro_lorekeeper_body.nut`
  - `scripts/items/legend_armor/tabard/necro_embalmbed_priest_body.nut`
  - `scripts/items/legend_helmets/vanity/necro_lorekeeper_head.nut`
  - `scripts/items/misc/necro_skeleton_potion.nut`
  - `scripts/items/misc/necro_zombie_potion.nut`
  - `scripts/items/spawns/zombie_dog.nut`
  - `scripts/items/weapons/necro_lorekeeper_book.nut`
  - `scripts/scenarios/world/necro_lorekeeper_scenario.nut`
  - `scripts/skills/actives/mod_banshee_scream.nut`
  - `scripts/skills/actives/mod_ghost_depossess.nut`
  - `scripts/skills/actives/mod_ghost_phase_through.nut`
  - `scripts/skills/actives/mod_ghost_possess.nut`
  - `scripts/skills/actives/mod_horrific_scream.nut`
  - `scripts/skills/actives/mod_insect_breath.nut`
  - `scripts/skills/actives/mod_raise_all_undead.nut`
  - `scripts/skills/actives/mod_summon_skeleton.nut`
  - `scripts/skills/actives/mod_summon_zombie.nut`
  - `scripts/skills/actives/mod_summon_zombie_dog.nut`
  - `scripts/skills/backgrounds/necro_ancient_auxiliary.nut`
  - `scripts/skills/backgrounds/necro_ancient_honour_guard.nut`
  - `scripts/skills/backgrounds/necro_ancient_legionary.nut`
  - `scripts/skills/backgrounds/necro_banshee.nut`
  - `scripts/skills/backgrounds/necro_embalmbed_priest.nut`
  - `scripts/skills/backgrounds/necro_embalmbed_slave.nut`
  - `scripts/skills/backgrounds/necro_embalmbed_soldier.nut`
  - `scripts/skills/backgrounds/necro_fallen_hero.nut`
  - `scripts/skills/backgrounds/necro_ghost.nut`
  - `scripts/skills/backgrounds/necro_lorekeeper.nut`
  - `scripts/skills/backgrounds/necro_necrosavant.nut`
  - `scripts/skills/backgrounds/necro_skeledog.nut`
  - `scripts/skills/backgrounds/necro_zombie.nut`
  - `scripts/skills/effects/lorekeeper_skull_spawn_effect.nut`
  - `scripts/skills/effects/mod_ghost_possessed_effect.nut`
  - `scripts/skills/effects/mod_ghost_possessed_player_effect.nut`
  - `scripts/skills/effects/true_possessed_undead_effect.nut`
  - `scripts/skills/effects/true_possessing_undead_effect.nut`
  - `scripts/skills/injury_permanent/missing_head_injury.nut`
  - `scripts/skills/injury_permanent/weakened_post_resurrected.nut`
  - `scripts/skills/perks/perk_ancient_knowledge.nut`
  - `scripts/skills/perks/perk_ghost_ghastly_touch.nut`
  - `scripts/skills/perks/perk_ghost_phase.nut`
  - `scripts/skills/perks/perk_ghost_soul_eater.nut`
  - `scripts/skills/perks/perk_ghost_spectral_body.nut`
  - `scripts/skills/perks/perk_ghost_vanish.nut`
  - `scripts/skills/perks/perk_mummy_cursed_body.nut`
  - `scripts/skills/perks/perk_mummy_insect_breath.nut`
  - `scripts/skills/perks/perk_skeleton_harden_bone.nut`
  - `scripts/skills/perks/perk_skeleton_reconstruction.nut`
  - `scripts/skills/perks/perk_summon_skeleton.nut`
  - `scripts/skills/perks/perk_summon_zombie.nut`
  - `scripts/skills/perks/perk_summon_zombie_dog.nut`
  - `scripts/skills/perks/perk_zombie_fallen_hero.nut`
  - `scripts/skills/perks/perk_zombie_feasting_bite.nut`
  - `scripts/skills/perks/perk_zombie_infectious_bite.nut`
  - `scripts/skills/perks/perk_zombie_puppet.nut`
  - `scripts/skills/perks/perk_zombie_undying.nut`
  - `scripts/skills/racial/fallen_hero_racial.nut`

- Deleting OSS leftovers
  - `scripts/skills/traits/cr_fleshless_trait.nut` (deleted)
  - `scripts/skills/traits/chirublessing.nut` (deleted)
  - `scripts/skills/traits/crfake_militiacaptain_trait.nut` (deleted)
  - `scripts/skills/traits/crfake_absentregent_trait.nut` (deleted)
  - `scripts/skills/traits/crfake_kingsguard_trait.nut` (deleted)


-----------------------------------------------------------------------------------------------------

## 8.1.4

- Fixed an issue with Barbarian bros
  - `mod_sellswords/config/z_background_perks.nut`

- Added Minstrel clause for Breaky
  - `mod_sellswords/config/z_background_perks.nut`

- Fixed tooltip breaking from previous changes - Breaky
  - `mod_sellswords/hooks/skills/actives/legend_sling_heavy_stone_skill.nut`

- Fixed small typo - Breaky
  - `scripts/scenarios/world/sellswords_scenario.nut`

- Fixed small syntax error - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_legend_smackdown.nut`

- Updated the flask items and associated skills
  - `mod_sellswords/hooks/items/tools/acid_flask_item.nut`
  - `mod_sellswords/hooks/items/tools/daze_bomb_item.nut`
  - `mod_sellswords/hooks/items/tools/fire_bomb_item.nut`
  - `mod_sellswords/hooks/items/tools/holy_water_item.nut`
  - `mod_sellswords/hooks/items/tools/smoke_bomb_item.nut`
  - `mod_sellswords/hooks/skills/actives/throw_acid_flask.nut`
  - `mod_sellswords/hooks/skills/actives/throw_daze_bomb_skill.nut`
  - `mod_sellswords/hooks/skills/actives/throw_fire_bomb_skill.nut`
  - `mod_sellswords/hooks/skills/actives/throw_holy_water.nut`
  - `mod_sellswords/hooks/skills/actives/throw_smoke_bomb_skill.nut`
  - `scripts/items/tools/acid_flask_item_02.nut`
  - `scripts/skills/actives/throw_acid_flask_02.nut`

- Fixed the enemy entity for the Dryads on the world map and dead cloth layers
  - `brushes/dryad_entities.brush`
  - `gfx/dryad_entities.png`

- Fixed the MC hook for the Dryad beasts
  - `scripts/entity/tactical/enemies/dryad_snake.nut`
  - `scripts/entity/tactical/enemies/dryad_wolf.nut`

- Adjusting the party description to read better
  - `mod_sellswords/hooks/factions/actions/send_beast_roamers_action.nut`

- Gave the Dryad Archers footwork
  - `scripts/entity/tactical/enemies/dryad_enemy_archer.nut`

- Rewrite tooltips - Breaky
  - `mod_sellswords/hooks/items/tools/acid_flask_item.nut`
  - `mod_sellswords/hooks/items/tools/daze_bomb_item.nut`
  - `mod_sellswords/hooks/items/tools/fire_bomb_item.nut`
  - `mod_sellswords/hooks/items/tools/holy_water_item.nut`
  - `mod_sellswords/hooks/items/tools/smoke_bomb_item.nut`

- Rewrite tooltips and add functions necessary for this to be a ammo based consumable - Breaky
  - `scripts/items/tools/acid_flask_item_02.nut`

- Add clause for bomb and flasks to require Alchemy retinue to refill ammo - Breaky
  - `mod_sellswords/hooks/states/asset_manager.nut`

- Update tooltip of what the retinue Alchemy retinue does - Breaky
  - `mod_sellswords/hooks/retinue/alchemist_follower.nut`

- Add #setItem and consume\check ammo directly from the set item - Breaky
  - `mod_sellswords/hooks/skills/actives/throw_acid_flask.nut`
  - `mod_sellswords/hooks/skills/actives/throw_daze_bomb_skill.nut`
  - `mod_sellswords/hooks/skills/actives/throw_fire_bomb_skill.nut`
  - `mod_sellswords/hooks/skills/actives/throw_holy_water.nut`
  - `mod_sellswords/hooks/skills/actives/throw_smoke_bomb_skill.nut`
  - `scripts/skills/actives/throw_acid_flask_02.nut`


-----------------------------------------------------------------------------------------------------

## 8.1.3

- Forgot to add the perk addition fix to Charge
  - `scripts/skills/perks/perk_crAudaciouscharge.nut`

- Fixed bad function params causing you to always activate even outside of enemy ZoC
  - `scripts/skills/perks/perk_armor_mastery_cloth.nut`


-----------------------------------------------------------------------------------------------------

## 8.1.2

- Changed the switch case to an if check to stop DamageType errors
  - `scripts/skills/racial/dryad_racial.nut`

- Remove the hook for fluid weapon to fix the negative ini problem - Breaky
  - `mod_sellswords/hooks_ptr/skills/perks/perk_ptr_fluid_weapon.nut`

- Added an actual description instead of it having the perk one
  - `scripts/skills/actives/zcr_charge.nut`

- Fixed event bros not getting their background perk
  - `mod_sellswords/config/z_background_perks.nut`

- Reverted the perk addition system since it was causing issues
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`


-----------------------------------------------------------------------------------------------------

## 8.1.1

- Added tooltip for stun effect if you have Staff Spins - Breaky
  - `mod_sellswords/hooks/skills/actives/legend_sling_heavy_stone_skill.nut`

- Reverted a change to the originID grab
  - `mod_sellswords/hooks/entity/world/player_party.nut`


-----------------------------------------------------------------------------------------------------

## 8.1.0

- Added the "Mystic Staff" weapon type - Breaky
  - `scripts/items/weapons/dryad/dryad_staff.nut`

- Fix an issue with the skill - Breaky
  - `scripts/skills/actives/natural_regrowth.nut`

- Added the new gfx for the Legendary Spear
  - `gfx/ui/items/weapons/melee/ssu_ghost_spear.png`
  - `gfx/ui/items/weapons/melee/ssu_ghost_spear_70x70.png`

- Added\updated the armour mastery icons
  - `gfx/ui/perks/crSpecialize_ca.png`
  - `gfx/ui/perks/crSpecialize_ca_bw.png`
  - `gfx/ui/perks/crSpecialize_ha.png`
  - `gfx/ui/perks/crSpecialize_ha_bw.png`
  - `gfx/ui/perks/crSpecialize_la.png`
  - `gfx/ui/perks/crSpecialize_la_bw.png`
  - `gfx/ui/perks/crSpecialize_ma.png`
  - `gfx/ui/perks/crSpecialize_ma_bw.png`

- Updated all the other perk icons, mostly just clean-up and consistency
  - `gfx/ui/perks/...`

- Updated some skill icons
  - `gfx/skills/active_banner_wave.png`
  - `gfx/skills/active_banner_wave_bw.png`
  - `gfx/skills/cr_charge.png`
  - `gfx/skills/cr_charge_sw.png`
  - `gfx/skills/dryad_forest_blessing.png`
  - `gfx/skills/dryad_forest_blessing_sw.png`

- Deleted a number of unused skills
  - `gfx/skills/grass_riposte.png`
  - `gfx/skills/grass_riposte_sw.png`
  - `gfx/skills/grass_slash.png`
  - `gfx/skills/grass_slash_sw.png`
  - `gfx/skills/grass_swing.png`
  - `gfx/skills/grass_swing_sw.png`
  - `gfx/skills/ice_riposte.png`
  - `gfx/skills/ice_riposte_sw.png`
  - `gfx/skills/ice_slash.png`
  - `gfx/skills/ice_slash_sw.png`
  - `gfx/skills/ice_swing.png`
  - `gfx/skills/ice_swing_sw.png`
  - `gfx/skills/perk_sprint_03.png`
  - `gfx/skills/perk_sprint_03_sw.png`

- Added a clause to prevent Dryad corpses being raised as undead
  - `scripts/entity/tactical/enemies/dryad_enemy_archer.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_boss.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_grunt.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_shaman.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_tamer.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_warrior.nut`

- Removed an old racial script that bugged out damage calcs
  - `scripts/entity/tactical/enemies/dryad_lindy.nut`
  - `scripts/entity/tactical/enemies/dryad_lindy_tail.nut`

- Added MC clauses for the MC beast skills and additional Legendary skills
  - `scripts/entity/tactical/enemies/dryad_lindy.nut`
  - `scripts/entity/tactical/enemies/dryad_lindy_tail.nut`
  - `scripts/entity/tactical/enemies/dryad_snake.nut`
  - `scripts/entity/tactical/enemies/dryad_unhold.nut`
  - `scripts/entity/tactical/enemies/dryad_wolf.nut`

- Updated the dialogue a little
  - `scripts/events/events/anatomist_recruit_event.nut`

- Made warrior sets a little more reliable
  - `mod_sellswords/config/dryad_armors.nut`

- Added new cloth armour mastery and renamed the old spec perks to the new mastery ones
  - `scripts/skills/effects/ptr_armor_fatigue_recovery_effect.nut`
  - `scripts/skills/perks/perk_armor_mastery_cloth.nut`
  - `scripts/skills/perks/perk_laspecialize.nut -> .../scripts/skills/perks/perk_armor_mastery_light.nut`
  - `scripts/skills/perks/perk_maspecialize.nut -> .../scripts/skills/perks/perk_armor_mastery_medium.nut`
  - `scripts/skills/perks/perk_haspecialize.nut -> .../scripts/skills/perks/perk_armor_mastery_heavy.nut`
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`
  - `mod_sellswords/config/strings.nut`
  - `mod_sellswords/config/y_perk_defs.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_defense.nut`

- Updated old HAM perk
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_betrayer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/executioner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/hedge_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/knight.nut`
  - `scripts/entity/tactical/enemies/crDeathknight.nut`
  - `scripts/entity/tactical/enemies/crFallenbetrayer.nut`
  - `scripts/entity/tactical/humans/crHedgeKnight.nut`
  - `scripts/entity/tactical/humans/crHonoraryknight.nut`
  - `scripts/entity/tactical/humans/crKnight.nut`
  - `scripts/entity/tactical/humans/crKnight_guest.nut`
  - `scripts/entity/tactical/humans/crKnightcommander.nut`
  - `scripts/entity/tactical/humans/crLindwurm_slayer.nut`

- Fixed bad file path
  - `scripts/items/weapons/named/cr_named_orc_sword_2h.nut`

- Fixed a missing _ that wasn't calling the object properly
  - `scripts/items/legend_helmets/helm/cr_emperors_countenance.nut`

- Another update to Dryad gfx + bug fixes
  - `brushes/dryad_entities.brush`
  - `gfx/dryad_entities.png`
  - `gfx/skills/dryad_forest_blessing.png`
  - `gfx/skills/dryad_forest_blessing_sw.png`
  - `gfx/skills/dryad_natural_regrowth.png`
  - `gfx/skills/dryad_natural_regrowth_sw.png`
  - `gfx/skills/dryad_summon_lindy.png`
  - `gfx/skills/dryad_summon_lindy_sw.png`
  - `gfx/skills/dryad_summon_snake.png`
  - `gfx/skills/dryad_summon_snake_sw.png`
  - `gfx/skills/dryad_summon_unhold.png`
  - `gfx/skills/dryad_summon_unhold_sw.png`
  - `gfx/skills/dryad_summon_wolf.png`
  - `gfx/skills/dryad_summon_wolf_sw.png`
  - `gfx/ui/perks/perk_natural_regrowth.png`
  - `gfx/ui/perks/perk_natural_regrowth_bw.png`
  - `scripts/skills/actives/forest_blessing.nut`
  - `scripts/skills/actives/natural_regrowth.nut`
  - `scripts/skills/actives/summon_dryad_lindy.nut`
  - `scripts/skills/actives/summon_dryad_snake.nut`
  - `scripts/skills/actives/summon_dryad_unhold.nut`
  - `scripts/skills/actives/summon_dryad_wolf.nut`
  - `scripts/skills/effects/forest_blessing_effect.nut`

- Added the bloodied ability boost and updated the tooltip
  - `scripts/items/weapons/special/ssu_legendary_cleaver.nut`

- Fixed up the difficulty event and the player_party hook
  - `mod_sellswords/hooks/entity/world/player_party.nut`
  - `scripts/events/events/special/crcheck_difficulty_event.nut`

- Cleaned up some code
  - `mod_sellswords/hooks/skills/perks/perk_debilitate.nut`
  - `mod_sellswords/hooks/skills/perks/perk_fast_adaption.nut`
  - `mod_sellswords/hooks/skills/perks/perk_fearsome.nut`
  - `mod_sellswords/hooks/skills/perks/perk_last_stand.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_balance.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_barter_greed.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_blend_in.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_evasion.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_in_the_zone.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_lithe.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_muscularity.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_net_casting.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_piercing_shot.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_shields_up.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_slaughter.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_smackdown.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_terrifying_visage.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_throw_sand.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_tumble.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_unarmed_training.nut`
  - `mod_sellswords/hooks/skills/perks/perk_lookout.nut`
  - `mod_sellswords/hooks/skills/perks/perk_mastery_fist.nut`
  - `mod_sellswords/hooks/skills/perks/perk_mastery_throwing.nut`
  - `mod_sellswords/hooks/skills/perks/perk_nimble.nut`
  - `mod_sellswords/hooks/skills/perks/perk_overwhelm.nut`
  - `mod_sellswords/hooks/skills/perks/perk_quick_hands.nut`
  - `mod_sellswords/hooks/skills/perks/perk_sundering_strikes.nut`
  - `mod_sellswords/hooks/skills/perks/perk_underdog.nut`

- Reworked the way perks are added to the tree to clean up perk rows
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`
  - `mod_sellswords/hooks/skills/perks/perk_adrenalin.nut`
  - `mod_sellswords/hooks/skills/perks/perk_footwork.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_athlete.nut`
  - `mod_sellswords/hooks/skills/perks/perk_rotation.nut`
  - `scripts/skills/perks/perk_crAudaciouscharge.nut`

- Added PTR perk tree compatibility, added new equipment variety to the Veteran Sellswords, and added new names and background descriptions to the Dryads
  - `scripts/config/a_sellswords_character_names.nut`
  - `scripts/skills/backgrounds/crsellsword_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_archer_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_avatar_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_grunt_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_shaman_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_tamer_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_warrior_background.nut`

- Added PTR compatibility
  - `mod_sellswords/hooks/skills/traits/huge_trait.nut`

- Fixed the Shaman's and Tamers having the wrong tree
  - `mod_sellswords/hooks/config/z_perks_tree_magic.nut`

- Updated various entries and added a more robust system
  - `mod_sellswords/config/z_background_perks.nut`

- Added new icon for the crSellswords
  - `gfx/ui/backgrounds/veteran_sellsword_background.png`

- Updated some options for the SS Origin
  - `scripts/events/events/sellswords_intro_event.nut`
  - `scripts/scenarios/world/sellswords_scenario.nut`
  - `scripts/!mods_preload/mod_sellswords.nut`

- Updated the "true damage" to 30% and added a combat log popup
  - `scripts/skills/traits/dryad_thorns_trait.nut`


-----------------------------------------------------------------------------------------------------

## 8.0.3

- Removed a couple duplicate names
  - `scripts/config/a_sellswords_character_names.nut`

- Created an event to recruit an Anatomist for origins without access to them otherwise
  - `scripts/events/events/anatomist_recruit_event.nut`

- Forgot to add a local variable for distanceToNextAlly
  - `mod_sellswords/hooks/factions/actions/send_beast_roamers_action.nut`

- Replaced the placeholder descriptions and adjusted stat values slightly
  - `scripts/items/weapons/dryad/dryad_bow.nut`
  - `scripts/items/weapons/dryad/dryad_cleaver.nut`
  - `scripts/items/weapons/dryad/dryad_spear.nut`
  - `scripts/items/weapons/dryad/dryad_staff.nut`

- Forgot an edit I needed to make
  - `scripts/ai/tactical/behaviors/ai_dryad_summon.nut`


-----------------------------------------------------------------------------------------------------

## 8.0.2

- Fixed an error that occurred if huge was removed - Breaky
  - `mod_sellswords/hooks/skills/traits/huge_trait.nut`

- Fix #onTargetHit checks because they were pre-refactor - Breaky
  - `scripts/skills/effects/phantom_strike_effect.nut`

- Forgot to make the thorn trait proc on armour hits, not hp ones
  - `scripts/skills/traits/dryad_thorns_trait.nut`

- Cleaned up the heavy armour penalty effect
  - `scripts/skills/effects/ptr_armor_fatigue_recovery_effect.nut`

- Fixed a bad hook format
  - `mod_sellswords/hooks/config/factions.nut`

- Deleted and fixed a back hook effect
  - `mod_sellswords/hooks/skills/effects/legend_lw_relationship_effect.nut`
  - `mod_sellswords/hooks/skills/traits/legend_lw_relationship_trait.nut` (deleted)
  - `scripts/skills/effects/cr_knights_negative_effect.nut` (deleted)
  - `scripts/skills/effects/cr_knights_positive_effect.nut` (deleted)

- Updated the difficulty event
  - `scripts/events/events/special/crcheck_difficulty_event.nut`

- Deleted old pics folder since none of the images are in use anymore
  - `gfx/ui/pics/...` (deleted)


-----------------------------------------------------------------------------------------------------

## 8.0.1

- Fixed a broken isNew error
  - `scripts/skills/backgrounds/crsellsword_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_archer_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_avatar_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_grunt_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_shaman_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_tamer_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_warrior_background.nut`


-----------------------------------------------------------------------------------------------------

## 8.0.0

- Fix ghost knight to drop the proper reproach of the old gods - Breaky
  - `mod_sellswords/hooks/entity/tactical/enemies/ghost_knight.nut`

- Revert huge changes because of msu bug - Breaky
  - `mod_sellswords/hooks/items/weapons/weapon.nut`
  - `mod_sellswords/hooks/skills/traits/huge_trait.nut`

- Updated the background to get their "free" perk on generation
  - `scripts/skills/backgrounds/crsellsword_background.nut`

- Replaced the weeb names with historical merc ones
  - `scripts/config/a_sellswords_character_names.nut`

- Added the crSellsword background to the roster list
  - `scripts/scenarios/world/sellswords_scenario.nut`

- Updated the list with alphabetical sorting
  - `scripts/!mods_preload/mod_sellswords.nut`

- Updated the AI to include some skills that were recently added and got overlooked
  - `mod_sellswords/hooks/ai/tactical/behaivors/ai_attack_default.nut`
  - `mod_sellswords/hooks/ai/tactical/behaivors/ai_attack_swing.nut`
  - `mod_sellswords/hooks/ai/tactical/behaivors/ai_warcry.nut`

- Fixed a surcoat bug with the standard bearer
  - `mod_sellswords/hooks/entity/tactical/humans/standard_bearer.nut`

- Adding, expanding on, and rebalancing the Dryad faction
  - `mod_sellswords/config/dryad_armors.nut`
  - `mod_sellswords/config/dryad_sprite_table.nut`
  - `mod_sellswords/config/faction_sellswords.nut`
  - `mod_sellswords/hooks/ai/tactical/agents/barbarian_beastmaster_agent.nut`
  - `mod_sellswords/hooks/config/faction_traits.nut`
  - `mod_sellswords/hooks/config/factions.nut`
  - `mod_sellswords/hooks/factions/actions/send_beast_roamers_action.nut`
  - `scripts/ai/tactical/agents/dryad_shaman_agent.nut`
  - `scripts/ai/tactical/behaviors/ai_dryad_buff.nut`
  - `scripts/ai/tactical/behaviors/ai_dryad_summon.nut`
  - `scripts/config/a_sellswords_global.nut`
  - `scripts/config/spawnlist_dryad.nut`
  - `scripts/entity/tactical/enemies/dryad_archer.nut <- .../scripts/entity/tactical/enemies/dryad_enemy_archer.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_boss.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_grunt.nut`
  - `scripts/entity/tactical/enemies/dryad_shaman.nut <- .../scripts/entity/tactical/enemies/dryad_enemy_shaman.nut`
  - `scripts/entity/tactical/enemies/dryad_enemy_tamer.nut`
  - `scripts/entity/tactical/enemies/dryad_warrior.nut <- .../scripts/entity/tactical/enemies/dryad_enemy_warrior.nut`
  - `scripts/entity/world/locations/dryad_tree_location.nut`
  - `scripts/events/events/dryad_tree_enter_event.nut`
  - `scripts/events/events/ssu_dryad_event.nut`
  - `scripts/factions/dryad_faction.nut`
  - `scripts/skills/actives/natural_regrowth.nut`
  - `scripts/skills/backgrounds/ssu_dryad_background.nut`
  - `scripts/skills/effects/dryad_guardian_effect.nut`
  - `scripts/skills/traits/dryad_thorns_trait.nut`
  - `scripts/items/ammo/forest_heart_ammo.nut`
  - `scripts/items/legend_helmets/hood/dryad_horns.nut`
  - `scripts/items/legend_helmets/helm/dryad_helm_warrior.nut`
  - `scripts/items/legend_helmets/helm/dryad_helm_tamer.nut`
  - `scripts/items/legend_helmets/helm/dryad_helm_shaman.nut`
  - `scripts/items/legend_helmets/helm/dryad_helm_archer.nut`
  - `scripts/items/legend_armor/plate/dryad_plate_warrior.nut`
  - `scripts/items/legend_armor/plate/dryad_plate_tamer.nut`
  - `scripts/items/legend_armor/plate/dryad_plate_shaman.nut`
  - `scripts/items/legend_armor/plate/dryad_plate_grunt.nut`
  - `scripts/items/legend_armor/plate/dryad_plate_archer.nut`
  - `scripts/items/legend_armor/plate/dryad_plate.nut` (deleted)
  - `scripts/items/legend_armor/cloth/dryad_cloth.nut` (deleted)
  - `scripts/items/legend_armor/cloak/dryad_cloak_warrior.nut`
  - `scripts/items/legend_armor/cloak/dryad_cloak_tamer.nut`
  - `scripts/items/legend_armor/cloak/dryad_cloak_shaman.nut`
  - `scripts/items/legend_armor/cloak/dryad_cloak_grunt.nut`
  - `scripts/items/legend_armor/cloak/dryad_cloak_archer.nut`
  - `scripts/items/legend_armor/cloak/dryad_cloak.nut` (deleted)
  - `scripts/items/legend_armor/chain/dryad_chain_warrior.nut`
  - `scripts/items/legend_armor/chain/dryad_chain_tamer.nut`
  - `scripts/items/legend_armor/chain/dryad_chain_shaman.nut`
  - `scripts/items/legend_armor/chain/dryad_chain_grunt.nut`
  - `scripts/items/legend_armor/chain/dryad_chain_archer.nut`
  - `scripts/items/legend_armor/chain/dryad_chain.nut` (deleted)
  - `scripts/items/legend_armor/armor_upgrades/dryad_pauldrons_warrior.nut`
  - `scripts/items/legend_armor/armor_upgrades/dryad_pauldrons_tamer.nut`
  - `scripts/items/legend_armor/armor_upgrades/dryad_pauldrons_shaman.nut`
  - `scripts/items/legend_armor/armor_upgrades/dryad_pauldrons_grunt.nut`
  - `scripts/items/legend_armor/armor_upgrades/dryad_pauldrons_archer.nut`
  - `scripts/items/legend_armor/armor_upgrades/dryad_pauldrons.nut` (deleted)
  - `scripts/items/weapons/dryad/dryad_bow.nut`
  - `scripts/items/weapons/dryad/dryad_spear.nut`
  - `scripts/items/weapons/barbarians/legend_antler_cleaver.nut -> .../scripts/items/weapons/dryad/dryad_cleaver.nut`
  - `scripts/items/legend_armor/cloth/dryad_cloth.nut`
  - `scripts/items/weapons/dryad/dryad_staff.nut`
  - `scripts/items/weapons/dryad/dryad_flail.nut`
  - `gfx/ui/backgrounds/dryad_archer_background.png`
  - `gfx/ui/backgrounds/dryad_avatar_background.png`
  - `gfx/ui/backgrounds/dryad_background.png`
  - `gfx/ui/backgrounds/dryad_shaman_background.png`
  - `gfx/ui/backgrounds/dryad_tamer_background.png`
  - `gfx/ui/backgrounds/dryad_warrior_background.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_plate_04.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_plate_03.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_plate_02.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_plate_01.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_plate_00.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_pauldrons_04.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_pauldrons_03.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_pauldrons_02.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_pauldrons_01.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_pauldrons_00.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_cloth_04.png` (deleted)
  - `gfx/ui/items/legend_armor/inventory_dryad_cloth_03.png` (deleted)
  - `gfx/ui/items/legend_armor/inventory_dryad_cloth_02.png` (deleted)
  - `gfx/ui/items/legend_armor/inventory_dryad_cloth_01.png` (deleted)
  - `gfx/ui/items/legend_armor/inventory_dryad_cloth_00.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_cloak_04.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_cloak_03.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_cloak_02.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_cloak_01.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_cloak_00.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_chain_04.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_chain_03.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_chain_02.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_chain_01.png`
  - `gfx/ui/items/legend_armor/inventory_dryad_chain_00.png`
  - `gfx/ui/items/legend_armor/icon_dryad_plate_04.png`
  - `gfx/ui/items/legend_armor/icon_dryad_plate_03.png`
  - `gfx/ui/items/legend_armor/icon_dryad_plate_02.png`
  - `gfx/ui/items/legend_armor/icon_dryad_plate_01.png`
  - `gfx/ui/items/legend_armor/icon_dryad_plate_00.png`
  - `gfx/ui/items/legend_armor/icon_dryad_pauldrons_04.png`
  - `gfx/ui/items/legend_armor/icon_dryad_pauldrons_03.png`
  - `gfx/ui/items/legend_armor/icon_dryad_pauldrons_02.png`
  - `gfx/ui/items/legend_armor/icon_dryad_pauldrons_01.png`
  - `gfx/ui/items/legend_armor/icon_dryad_pauldrons_00.png`
  - `gfx/ui/items/legend_armor/icon_dryad_cloth_04.png` (deleted)
  - `gfx/ui/items/legend_armor/icon_dryad_cloth_03.png` (deleted)
  - `gfx/ui/items/legend_armor/icon_dryad_cloth_02.png` (deleted)
  - `gfx/ui/items/legend_armor/icon_dryad_cloth_01.png` (deleted)
  - `gfx/ui/items/legend_armor/icon_dryad_cloth_00.png`
  - `gfx/ui/items/legend_armor/icon_dryad_cloak_04.png`
  - `gfx/ui/items/legend_armor/icon_dryad_cloak_03.png`
  - `gfx/ui/items/legend_armor/icon_dryad_cloak_02.png`
  - `gfx/ui/items/legend_armor/icon_dryad_cloak_01.png`
  - `gfx/ui/items/legend_armor/icon_dryad_cloak_00.png`
  - `gfx/ui/items/legend_armor/icon_dryad_chain_04.png`
  - `gfx/ui/items/legend_armor/icon_dryad_chain_03.png`
  - `gfx/ui/items/legend_armor/icon_dryad_chain_02.png`
  - `gfx/ui/items/legend_armor/icon_dryad_chain_01.png`
  - `gfx/ui/items/legend_armor/icon_dryad_chain_00.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_horns_00.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_horns_01.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_horns_02.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_horns_03.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_horns_04.png`
  - `gfx/ui/items/legend_helmets/icon_dryad_horns_05.png`
  - `gfx/ui/items/weapons/melee/druweapon_01.png -> .../gfx/ui/items/weapons/melee/dryad_cleaver.png`
  - `gfx/ui/items/weapons/melee/druweapon_01_70x70.png -> .../gfx/ui/items/weapons/melee/dryad_cleaver_70x70.png`
  - `gfx/ui/items/weapons/melee/dryad_spear.png`
  - `gfx/ui/items/weapons/melee/dryad_spear_70x70.png`
  - `gfx/ui/items/weapons/melee/dryad_staff.png`
  - `gfx/ui/items/weapons/melee/dryad_staff_70x70.png`
  - `gfx/ui/items/weapons/melee/dryad_flail.png`
  - `gfx/ui/items/weapons/melee/dryad_flail_70x70.png`
  - `gfx/ui/items/weapons/ranged/dryad_bow.png`
  - `gfx/ui/items/weapons/ranged/dryad_bow_70x70.png`
  - `gfx/ui/orientation/ss_dryad_archer.png`
  - `gfx/ui/orientation/ss_dryad_boss.png`
  - `gfx/ui/orientation/ss_dryad_grunt.png`
  - `gfx/ui/orientation/ss_dryad_shaman.png`
  - `gfx/ui/orientation/ss_dryad_tamer.png`
  - `gfx/ui/orientation/ss_dryad_warrior.png`
  - `scripts/skills/backgrounds/ssu_dryad_archer_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_avatar_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_grunt_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_shaman_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_tamer_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_warrior_background.nut`
  - `scripts/skills/backgrounds/ssu_dryad_background.nut` (deleted)
  - `gfx/dryad_entities.png`
  - `brushes/dryad_entities.brush`

- Updated some brushes\gfx
  - `brushes/chiru_orcs.brush`
  - `brushes/chiru_weapons.brush`
  - `brushes/dongfang.brush` (deleted)
  - `brushes/dryad_entities.brush`
  - `brushes/sellswords.brush`
  - `gfx/chiru_orcs.png`
  - `gfx/chiru_weapons.png`
  - `gfx/dongfang.png` (deleted)
  - `gfx/sellswords.png`

- Sorted some weapon icons
  - `gfx/ui/items/weapons/melee/cr_staff_01.png`
  - `gfx/ui/items/weapons/melee/cr_staff_01_70x70.png`
  - `gfx/ui/items/weapons/melee/changji.png <- .../gfx/ui/items/weapons/melee/cr_spontoon_01.png`
  - `gfx/ui/items/weapons/melee/changji_70x70.png <- .../gfx/ui/items/weapons/melee/cr_spontoon_01_70x70.png`
  - `gfx/ui/items/weapons/melee/icon_crorc_weapon_04.png`
  - `gfx/ui/items/weapons/melee/icon_crorc_weapon_04_70x70.png`
  - `gfx/ui/items/weapons/melee/jin_weapon_12.png <- .../gfx/ui/items/weapons/melee/cr_spontoon_03.png`
  - `gfx/ui/items/weapons/melee/jin_weapon_12_70.png <- .../gfx/ui/items/weapons/melee/cr_spontoon_03_70x70.png`
  - `gfx/ui/items/weapons/melee/jin_weapon_18.png <- .../gfx/ui/items/weapons/melee/cr_spontoon_02.png`
  - `gfx/ui/items/weapons/melee/jin_weapon_18_70.png <- .../gfx/ui/items/weapons/melee/cr_spontoon_02_70x70.png`
  - `gfx/ui/items/weapons/melee/named_jin_weapon_02.png <- .../gfx/ui/items/weapons/melee/named_spontoon_01.png`
  - `gfx/ui/items/weapons/melee/named_jin_weapon_02_70.png <- .../gfx/ui/items/weapons/melee/named_spontoon_01_70x70.png`
  - `gfx/ui/items/weapons/melee/named_jin_weapon_18.png <- .../gfx/ui/items/weapons/melee/named_spontoon_02.png`
  - `gfx/ui/items/weapons/melee/named_jin_weapon_18_70.png <- .../gfx/ui/items/weapons/melee/named_spontoon_02_70x70.png`
  - `gfx/ui/items/weapons/melee/orc_cleaver_2h.png <- .../gfx/ui/items/weapons/melee/named_orc_1h_sword.png`
  - `gfx/ui/items/weapons/melee/orc_cleaver_2h_70x70.png <- .../gfx/ui/items/weapons/melee/named_orc_1h_sword_70x70.png`
  - `gfx/ui/items/weapons/melee/orc_hammer_2h_low.png`
  - `gfx/ui/items/weapons/melee/orc_hammer_2h_low_70x70.png`
  - `gfx/ui/items/weapons/melee/orc_mace.png`
  - `gfx/ui/items/weapons/melee/orc_mace_70x70.png`
  - `gfx/ui/items/weapons/melee/orcweapon_03.png <- .../gfx/ui/items/weapons/melee/orc_spear.png`
  - `gfx/ui/items/weapons/melee/orcweapon_03_70x70.png <- .../gfx/ui/items/weapons/melee/orc_spear_70x70.png`
  - `gfx/ui/items/weapons/melee/polemace_03.png`
  - `gfx/ui/items/weapons/melee/ssu_lightning_sword.png`
  - `gfx/ui/items/weapons/melee/wildmen_089.png`
  - `gfx/ui/items/weapons/melee/wildmen_089_70x70.png`

- Updated entries to match the above changes
  - `mod_sellswords/config/items.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_berserker.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_warlord.nut`
  - `mod_sellswords/hooks/items/weapons/greenskins/legend_skullbreaker.nut`
  - `scripts/entity/tactical/enemies/crOrcPackleader.nut`
  - `scripts/entity/tactical/enemies/crOrcVanguard.nut`
  - `scripts/items/weapons/greenskins/cr_orc_mace.nut`
  - `scripts/items/weapons/greenskins/cr_orc_spear.nut`
  - `scripts/items/weapons/named/cr_named_orc_axe_infantry.nut`
  - `scripts/items/weapons/named/cr_named_orc_cleaver_2h.nut <- .../scripts/items/weapons/named/cr_named_orc_sword_1h.nut`
  - `scripts/items/weapons/named/named_spontoon.nut`
  - `scripts/items/weapons/spontoon01.nut`
  - `scripts/items/weapons/spontoon02.nut`
  - `scripts/items/weapons/spontoon03.nut`

- Added a Militia Armband inspired by another mod which increases resolve based on the number of bros with it on
  - `gfx/ui/items/accessory/militia_armband.png`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/marketplace_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/marketplace_oriental_building.nut`
  - `mod_sellswords/hooks/items/accessory/sergeant_badge_item.nut`
  - `mod_sellswords/hooks/scenarios/world/militia_scenario.nut`
  - `mod_sellswords/hooks/skills/backgrounds/militia_background.nut`
  - `scripts/items/accessory/militia_armband_item.nut`

- Deleted two redundant old backgrounds
  - `scripts/skills/backgrounds/cr_aktk_background.nut` (deleted)
  - `scripts/skills/backgrounds/crbladedancer_background.nut` (deleted)

- Deleted some old background icons that are no longer in use
  - `gfx/ui/backgrounds/background_71.png` (deleted)
  - `gfx/ui/backgrounds/background_baldedancer.png` (deleted)
  - `gfx/ui/backgrounds/background_barbarianhunter.png` (deleted)
  - `gfx/ui/backgrounds/background_base.png` (deleted)
  - `gfx/ui/backgrounds/background_desertstalker.png` (deleted)
  - `gfx/ui/backgrounds/background_rogue_01.png` (deleted)
  - `gfx/ui/backgrounds/background_rogue_02.png` (deleted)
  - `gfx/ui/backgrounds/background_rogue_03.png` (deleted)
  - `gfx/ui/backgrounds/background_rogue_04.png` (deleted)
  - `gfx/ui/backgrounds/background_rogue_05.png` (deleted)
  - `gfx/ui/backgrounds/background_rogue_06.png` (deleted)
  - `gfx/ui/backgrounds/background_rogue_07.png` (deleted)

- Moved over the old magic tree hook and tweaked it to account for Tamers and Shamans
  - `mod_sellswords/config/z_perks_tree_magic.nut -> .../mod_sellswords/hooks/config/z_perks_tree_magic.nut`

- Added a missing Sweep skill
  - `scripts/items/weapons/named/named_staff.nut`


-----------------------------------------------------------------------------------------------------

## 7.4.0

- Changed up the tooltip for added clarity on what "Direwolf Racial" meant
  - `scripts/items/misc/anatomist/direwolf_sequence_item.nut`

- Fixed the old rewrite stuff now that Legends has split up the Beastslayer stuff
  - `mod_sellswords/config/temp_world_state_hook.nut -> .../mod_sellswords/config/world_state_EA_hook.nut`
  - `scripts/states/world_state.nut` (TEMPORARY, WILL BE REMOVED ON NEW LEGENDS UPDATE)

- Added Resilient clause
  - `mod_sellswords/hooks/skills/effects/legend_redback_spider_poison_effect.nut`
  - `mod_sellswords/hooks/skills/effects/spider_poison_effect.nut`
  - `mod_sellswords/hooks/skills/effects/withered_effect.nut`

- Fixed the tooltip to include Resilient and added a cap of 7 like the skill says
  - `mod_sellswords/hooks/skills/effects/overwhelmed_effect.nut`

- Updated the Sellsword origin to display the perk taken based on mod configs, lowered the wage penalty, and added a few more perks to pick from
  - `scripts/scenarios/world/sellswords_scenario.nut`

- Updated the name of the Kriegsmesser (was longsword03) and gave it a new visual
  - `brushes/chiru_weapons.brush`
  - `gfx/chiru_weapons.png`
  - `gfx/ui/items/weapons/melee/cr_kreigsmesser.png`
  - `gfx/ui/items/weapons/melee/cr_kreigsmesser_70x70.png`
  - `mod_sellswords/hooks/entity/tactical/enemies/bandit_leader.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_bandit_warlord.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/hedge_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/oathbringer.nut`
  - `scripts/entity/tactical/enemies/crFallenbetrayer.nut`
  - `scripts/entity/tactical/humans/crBanditleaderwolf.nut`
  - `scripts/entity/tactical/humans/crHedgeKnight.nut`
  - `scripts/entity/tactical/humans/crOathbringer.nut`
  - `scripts/items/weapons/longsword03.nut -> .../scripts/items/weapons/ssu_kriegsmesser.nut`

- Removed the old gfx for the draft legendary weapons
  - `gfx/ui/items/weapons/melee/grass_sword_70x70.png`
  - `gfx/ui/items/weapons/melee/grass_sword_70x140.png`
  - `gfx/ui/items/weapons/melee/ice_sword_70x70.png`
  - `gfx/ui/items/weapons/melee/ice_sword_70x140.png`

- Rewrote Duelist and Grandslam perks to be more clear - Breaky
  - `mod_sellswords/config/strings.nut`
  - `mod_sellswords/hooks/config/strings.nut`

- Will now properly remove the effect if waiting - Breaky
  - `scripts/skills/perks/perk_crReachadvantage.nut`

- Removed a significant armor pen bonus for unarmed with Grandslam - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_legend_unarmed_training.nut`

- Will now apply on handgonnes - Breaky
  - `mod_sellswords/hooks/skills/effects/serpent_potion_effect.nut`

- Removed fatigue penalty bonus, was moved to weapon.nut - Breaky
  - `mod_sellswords/hooks/skills/traits/huge_trait.nut`

- Added a helper function to drop sequences on human enemies - Breaky
  - `mod_sellswords/config/sequence_logic.nut`

- Added onDeath with sequence checks if Hostile Sequences are enabled - Breaky
  - `mod_sellswords/hooks/entity/tactical/enemies/bandit_leader.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_bandit_veteran.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_bandit_warlord.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_champion.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_chosen.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/desert_devil.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/executioner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/hedge_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/master_archer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/nomad_leader.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/swordmaster.nut`
  - `scripts/entity/tactical/humans/crBanditSergeant.nut`
  - `scripts/entity/tactical/humans/crBanditZweihander.nut`
  - `scripts/entity/tactical/humans/crBanditleaderwolf.nut`
  - `scripts/entity/tactical/humans/crBarbarianChampionhigh.nut`
  - `scripts/entity/tactical/humans/crBarbarianKing.nut`
  - `scripts/entity/tactical/humans/crBarbarianZerker_High.nut`
  - `scripts/entity/tactical/humans/crBarbarianZerker_Low.nut`
  - `scripts/entity/tactical/humans/crBarbarianZweihander.nut`
  - `scripts/entity/tactical/humans/crBarbhunter.nut`
  - `scripts/entity/tactical/humans/crDesperado.nut`
  - `scripts/entity/tactical/humans/crDesperado_High.nut`
  - `scripts/entity/tactical/humans/crDesperado_Low.nut`
  - `scripts/entity/tactical/humans/crDesperado_Weak.nut`
  - `scripts/entity/tactical/humans/crHashshashin.nut`
  - `scripts/entity/tactical/humans/crHashshashin_High.nut`
  - `scripts/entity/tactical/humans/crHashshashin_Low.nut`
  - `scripts/entity/tactical/humans/crHedgeKnight.nut`
  - `scripts/entity/tactical/humans/crKnight.nut`
  - `scripts/entity/tactical/humans/crLindwurm_slayer.nut`
  - `scripts/entity/tactical/humans/crOathbringer.nut`
  - `scripts/entity/tactical/humans/crSellsword.nut`
  - `scripts/entity/tactical/humans/crSellsword_Banner.nut`
  - `scripts/entity/tactical/humans/crSellsword_Elite.nut`
  - `scripts/entity/tactical/humans/crSellsword_Lieutenant.nut`
  - `scripts/entity/tactical/humans/crSellsword_Polearm.nut`
  - `scripts/entity/tactical/humans/crSellsword_Ranger.nut`
  - `scripts/entity/tactical/humans/crSellsword_Sergeant.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Polearm.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Ranger.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Tank.nut`
  - `scripts/entity/tactical/humans/crSlayer.nut`

- Removed setupCategories because they're removed in later versions of MSU - Breaky
  - `mod_sellswords/hooks/items/weapons/oriental/firelance.nut`
  - `mod_sellswords/hooks/items/weapons/oriental/saif.nut`
  - `mod_sellswords/hooks/items/weapons/oriental/two_handed_saif.nut`
  - `mod_sellswords/hooks/items/weapons/oriental/two_handed_scimitar.nut`
  - `mod_sellswords/hooks/items/weapons/scimitar.nut`

- Hooked addSkill to apply Huge trait effects - Breaky
  - `mod_sellswords/hooks/items/weapons/weapon.nut`

- Reworked again, so they now work as advertised - Breaky
  - `mod_sellswords/hooks/skills/effects/debilitating_attack_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_bleed_prepared_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_graze_prepared_effect.nut`

- Fixed these so the effect is properly removed if quivers are changed - Breaky
  - `scripts/items/ammo/quiver_of_bleeding_arrows.nut`
  - `scripts/items/ammo/quiver_of_bleeding_bolts.nut`
  - `scripts/items/ammo/quiver_of_freezing_arrows.nut`
  - `scripts/items/ammo/quiver_of_freezing_bolts.nut`
  - `scripts/items/ammo/quiver_of_poisoned_arrows.nut`
  - `scripts/items/ammo/quiver_of_poisoned_bolts.nut`

- Move the arrow effect checks outside of the helper to avoid whatever was wrong in RotU - Breaky
  - `mod_sellswords/config/arrow_logic.nut`
  - `scripts/skills/effects/bleeding_arrows_effect.nut`
  - `scripts/skills/effects/flaming_arrows_effect.nut`
  - `scripts/skills/effects/freezing_arrows_effect.nut`
  - `scripts/skills/effects/phantom_strike_effect.nut`
  - `scripts/skills/effects/poisoned_arrows_effect.nut`


-----------------------------------------------------------------------------------------------------

## 7.3.8

- Fixed tooltip if ptr not enabled - Breaky
  - `mod_sellswords/hooks/config/strings.nut`

- Fixed the AP cost - Breaky
  - `mod_sellswords/hooks/skills/actives/rupture.nut`

- Fix for debil attack, will now apply to all hits on your own turn and 3 attacks of opportunity - Breaky
  - `mod_sellswords/hooks/skills/effects/debilitating_attack_effect.nut`

- Fix for graze prepared attack, will now apply to all hits on your own turn and 3 attacks of opportunity - Breaky
  - `mod_sellswords/hooks/skills/effects/legend_graze_prepared_effect.nut`

- Added floor damage to avoid weird values - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_legend_unarmed_training.nut`

- Fix for bleed prepared attack, will now apply to all hits on your own turn and 3 attacks of opportunity - Breaky
  - `mod_sellswords/hooks/skills/effects/legend_bleed_prepared_effect.nut`

- New effects as part of the arrow refactor - Breaky
  - `scripts/skills/effects/bleeding_arrows_effect.nut`
  - `scripts/skills/effects/freezing_arrows_effect.nut`
  - `scripts/skills/effects/poisoned_arrows_effect.nut`

- Add effects on bolts and arrow items - Breaky
  - `scripts/items/ammo/quiver_of_bleeding_arrows.nut`
  - `scripts/items/ammo/quiver_of_bleeding_bolts.nut`
  - `scripts/items/ammo/quiver_of_freezing_arrows.nut`
  - `scripts/items/ammo/quiver_of_freezing_bolts.nut`
  - `scripts/items/ammo/quiver_of_poisoned_arrows.nut`
  - `scripts/items/ammo/quiver_of_poisoned_bolts.nut`

- Added checks to see if a weapon is equipped - Breaky
  - `scripts/skills/effects/flaming_arrows_effect.nut`
  - `scripts/skills/effects/phantom_strike_effect.nut`

- Added a helper for arrow refactor - Breaky
  - `mod_sellswords/config/arrow_logic.nut`

- Deleted as part of the arrows refactor - Breaky
  - `mod_sellswords/hooks/skills/actives/hook_shoot_bolts_and_arrows.nut`

- Remove condition allowing to get legacy adventurer - Breaky
  - `scripts/events/events/crorc_fortress_destroyed_event.nut`

- Fix unarmed damage penetration - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_legend_unarmed_training.nut`


-----------------------------------------------------------------------------------------------------

## 7.3.7

- Fix duplicated conditions - Breaky
  - `hooks/contracts/contracts/hold_chokepoint_contract.nut`

- Fixed typo - Breaky
  - `hooks/skills/effects/legend_rations_effect.nut`

- Fixed a bad hook which was causing a crash - Breaky
  - `mod_sellswords/hooks/skills/actives/legend_bandage.nut`

- Used Necro's fixes from RotU - Breaky
  - `scripts/skills/actives/twinaxes_1.nut`

- Add a case where the charge can kill the target - Breaky
  - `scripts/skills/actives/zcr_charge.nut`

- Replaced Meek with Blend In - Breaky
  - `mod_sellswords/config/z_background_perks.nut`

- Attempt to fix debilitating attack applying to every hit from spearwall for an entire turn - Breaky
  - `mod_sellswords/hooks/skills/effects/debilitating_attack_effect.nut`

- Added a hard incompatibility with background perks mod - Breaky
  - `scripts/!mods_preload/mod_sellswords.nut`

- Set fatigue multiplier to be additive - Breaky
  - `scripts/skills/effects/crfallenbetrayer_potion_effect.nut`


-----------------------------------------------------------------------------------------------------

## 7.3.6

- Now no longer applies the effect if no weapon is equipped - Breaky
  - `mod_sellswords/hooks/skills/actives/hook_shoot_bolts_and_arrows.nut`

- Refactor this again to save a corruption error when too much savescumming happens - Breaky
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`

- Reverted last change and modified effect to refund when you reach 15 hitchance - Breaky
  - `mod_sellswords/hooks/skills/legend_favoured_enemy_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_favoured_enemy_master_archer.nut`


-----------------------------------------------------------------------------------------------------

## 7.3.5

- Added a check to see if weapon is still equipped and fix set killer from _user to actor - Breaky
  - `mod_sellswords/hooks/skills/actives/quick_shot.nut`
  - `mod_sellswords/hooks/skills/actives/shoot_bolt.nut`
  - `mod_sellswords/hooks/skills/actives/shoot_stake.nut`
  - `mod_sellswords/hooks/skills/actives/hook_shoot_bolts_and_arrows.nut`

- Hook fav enemies directly in perks - Breaky
  - `mod_sellswords/hooks/skills/legend_favoured_enemy_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_favoured_enemy_master_archer.nut`

- Added a check in char background to try to fix deserialization issue - Breaky
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`

- Refactor Sellswords origin to choose perk before campaign start - Breaky
  - `scripts/events/events/sellswords_intro_event.nut`
  - `scripts/scenarios/world/sellswords_scenario.nut`


-----------------------------------------------------------------------------------------------------

## 7.3.4

- Check if weapon is still equipped and fix set killer from _user to actor - Breaky
  - `mod_sellswords/hooks/skills/actives/quick_shot.nut`
  - `mod_sellswords/hooks/skills/actives/shoot_bolt.nut`
  - `mod_sellswords/hooks/skills/actives/shoot_stake.nut`

- Check if target is alive first - Breaky
  - `mod_sellswords/hooks/skills/effects/serpent_potion_effect.nut`

- treeHook so it applies to children files - Breaky
  - `mod_sellswords/hooks/skills/legend_favoured_enemy_skill.nut`

- Attempt to fix a bug with tournament and arena building - Breaky
  - `mod_sellswords/hooks/ui/screens/tooltip/tooltip_events.nut`

- Fixed mountain helm and named mountain helm variants - Breaky
  - `scripts/items/legend_helmets/helm/cr_mountain_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_named_mountain_helmet.nut`

- Changed names so it doesn't sound like a helmet - Breaky
  - `scripts/items/legend_armor/chain/cr_armor_hauberk_sleevless_named.nut`


-----------------------------------------------------------------------------------------------------

## 7.3.3

- Cleaned up msu 1.30 incompatibility - Breaky
  - `mod_sellswords/hooks/items/weapons/barbarians/heavy_javelin.nut`
  - `mod_sellswords/hooks/items/weapons/barbarians/heavy_throwing_axe.nut`
  - `mod_sellswords/hooks/items/weapons/greenskins/goblin_heavy_bow.nut`
  - `mod_sellswords/hooks/items/weapons/greenskins/goblin_spiked_balls.nut`
  - `mod_sellswords/hooks/items/weapons/named/named_javelin.nut`
  - `mod_sellswords/hooks/items/weapons/named/named_throwing_axe.nut`
  - `mod_sellswords/hooks/items/weapons/throwing_axe.nut`
  - `mod_sellswords/hooks/items/weapons/throwing_spear.nut`

- Added Actor to bleeding effect so killer gets rightly attributed and fixed damage - Breaky
  - `mod_sellswords/hooks/skills/actives/aimed_shot.nut`
  - `mod_sellswords/hooks/skills/actives/quick_shot.nut`
  - `mod_sellswords/hooks/skills/actives/shoot_bolt.nut`
  - `mod_sellswords/hooks/skills/actives/shoot_stake.nut`


-----------------------------------------------------------------------------------------------------

## 7.3.2

- Fixed regex comments - Breaky
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`

- Fixed a bad hook - Breaky
  - `mod_sellswords/hooks/skills/actives/bandage_ally_skill.nut`

- Attempt to fix ijirok ice effect immunity - Breaky
  - `mod_sellswords/hooks/skills/actives/quick_shot.nut`
  - `mod_sellswords/hooks/skills/actives/shoot_bolt.nut`
  - `mod_sellswords/scripts/skills/effects/ssu_ice_axe_effect.nut`

- Added new arrow effects - Breaky
  - `mod_sellswords/hooks/skills/actives/shoot_stake.nut`


-----------------------------------------------------------------------------------------------------

## 7.3.1

- Fixed FoB and Rhap being wrong row
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`

- Updated strings - Rygar
  - `mod_sellswords/hooks/config/strings.nut`

- Fixed Fire Arrows crashing the game on kill
  - `mod_sellswords/hooks/config/tactical_entity_common.nut`
  - `scripts/skills/effects/flaming_arrows_effect.nut`

- Fixed the kill count not being serialised
  - `scripts/skills/perks/perk_crrangedskill.nut`

- Cleaned up format and added some missing entities
  - `mod_sellswords/hooks/config/z_legends_fav_enemies.nut`

- Temporarily remove the new perk map for ptr cause ptr is fucky wucky - Breaky
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`

- Properly hook for ptr - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_duelist.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_balance.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_lithe.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_muscularity.nut`

- Fixed crRA effect not cleansing stored values
  - `scripts/skills/effects/crReachadvantage_effect.nut`

- Added a new hook to debil to allow for AoE attacks
  - `mod_sellswords/hooks/skills/effects/debilitating_attack_effect.nut`

- Reduced fat cost down to 15
  - `mod_sellswords/hooks/skills/actives/debilitate.nut`


-----------------------------------------------------------------------------------------------------

## 7.3.0

- Updated and fixed Emperor gearset
  - `mod_sellswords/config/chiru_helmets.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/skeleton_boss.nut`
  - `mod_sellswords/hooks/entity/world/locations/legendary/unique_goblin_city_location.nut`
  - `scripts/items/legend_armor/plate/cr_emperors_armor.nut`
  - `scripts/items/legend_helmets/helm/cr_emperors_countenance.nut`

- Fixed Debil tooltip - Rygar
  - `mod_sellswords/hooks/config/strings.nut`

- Moved Howl down the skill ordering
  - `scripts/skills/actives/howl_player.nut`

- Replace resilient with recuperation for sisterhood scenario - Breaky
  - `mod_sellswords/hooks/scenarios/world/legends_sisterhood_scenario.nut`

- Add #attachPerks and #buildPerkTree so the new perks are properly applied on all custom perk trees - Breaky
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`

- Deleted cause useless - Breaky
  - `mod_sellswords/hooks/skills/backgrounds/legend_assassin_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_berserker_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_druid_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_noble_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_witch_commander_background.nut`

- Add crblockmaster - Breaky
  - `mod_sellswords/hooks/skills/backgrounds/legend_crusader_commander_background.nut`

- Add new resilient - Breaky
  - `mod_sellswords/hooks/skills/backgrounds/legend_donkey_background.nut`

- Cleanup - Breaky
  - `mod_sellswords/hooks/skills/backgrounds/legend_ranger_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_ranger_commander_background.nut`

- Add veteran skill tree to classes that should have it - Breaky
  - `mod_sellswords/hooks/skills/backgrounds/veteran_background_hooks.nut`

- Lowered payout for completion
  - `scripts/contracts/contracts/explore_treasures_contract.nut`

- Updated stats on a couple legendary weps
  - `scripts/items/weapons/special/ssu_legendary_axe.nut`
  - `scripts/items/weapons/special/ssu_legendary_dagger.nut`

- Updated the hooks for buildings
  - `mod_sellswords/hooks/entity/world/settlements/buildings/weaponsmith_oriental_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/weaponsmith_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/marketplace_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/fletcher_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/armorsmith_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/alchemist_building.nut`

- Lowered the capacity to a flat 5 for all special quivers
  - `scripts/items/ammo/quiver_of_bleeding_arrows.nut`
  - `scripts/items/ammo/quiver_of_bleeding_bolts.nut`
  - `scripts/items/ammo/quiver_of_fire_arrows.nut`
  - `scripts/items/ammo/quiver_of_fire_bolts.nut`
  - `scripts/items/ammo/quiver_of_freezing_arrows.nut`
  - `scripts/items/ammo/quiver_of_freezing_bolts.nut`
  - `scripts/items/ammo/quiver_of_poisoned_arrows.nut`
  - `scripts/items/ammo/quiver_of_poisoned_bolts.nut`

- Stopped Ijirok from being chilled
  - `mod_sellswords/hooks/skills/actives/quick_shot.nut`
  - `mod_sellswords/hooks/skills/actives/shoot_bolt.nut`
  - `scripts/skills/effects/ssu_ice_axe_effect.nut`

- Fixed various scripts and cleaned up a bunch of perks\effects
  - `mod_sellswords/config/strings.nut`
  - `mod_sellswords/hooks/ai/tactical/behaivors/ai_attack_default.nut`
  - `scripts/items/weapons/barbarians/twinaxes_t1.nut`
  - `scripts/items/weapons/barbarians/twinaxes_t2.nut`
  - `scripts/items/weapons/barbarians/twinaxes_t3.nut`
  - `scripts/items/weapons/barbarians/twincleavers_t1.nut`
  - `scripts/items/weapons/barbarians/twincleavers_t2.nut`
  - `scripts/items/weapons/named/named_twinaxes.nut`
  - `scripts/items/weapons/named/named_twincleavers.nut`
  - `scripts/skills/actives/grass_slash.nut`
  - `scripts/skills/actives/ice_slash.nut`
  - `scripts/skills/actives/ice_swing.nut`
  - `scripts/skills/actives/pseudohack.nut`
  - `scripts/skills/actives/pseudomince.nut`
  - `scripts/skills/effects/crdagger_effect.nut`
  - `scripts/skills/effects/crdagger_new_effect.nut`
  - `scripts/skills/effects/crFoB_effect.nut`
  - `scripts/skills/perks/perk_crFoB.nut`

- Updated Legendary locations
  - `brushes/dryad_entities.brush`
  - `brushes/ssu_undead_entities.brush`
  - `gfx/ssu_undead_entities.png`
  - `mod_sellswords/hooks/factions/actions/build_unique_locations_action.nut`
  - `scripts/entity/world/locations/crorc_fortress_location.nut`
  - `scripts/entity/world/locations/crss_camp_location.nut`
  - `scripts/entity/world/locations/dryad_tree_location.nut`
  - `scripts/entity/world/locations/kriegsgeist_location.nut`
  - `scripts/events/events/dryad_tree_enter_event.nut`
  - `scripts/events/events/kriegsgeist_castle_enter_event.nut`

- Deleted old Legendary weapons
  - `scripts/items/weapons/special/named_sword_abt_durandal.nut`
  - `scripts/items/weapons/special/named_sword_abt_excalibur.nut`
  - `scripts/items/weapons/special/named_sword_abt_guinevere.nut`
  - `scripts/items/weapons/special/named_sword_abt_herbstnebel.nut`
  - `scripts/items/weapons/special/named_sword_abt_mikazuki.nut`
  - `scripts/items/weapons/special/named_sword_abt_mystletainn.nut`
  - `scripts/items/weapons/special/named_sword_abt_zhanlu.nut`
  - `scripts/items/weapons/special/ssu_sword_grass.nut`
  - `scripts/items/weapons/special/ssu_sword_ice.nut`


-----------------------------------------------------------------------------------------------------

## 7.2.6

- Fixed bad modern hook stuff
  - `mod_sellswords/hooks/events/events/dlc2/witchhut_destroyed_event.nut`
  - `mod_sellswords/hooks/events/events/dlc4/location/tundra_elk_destroyed_event.nut`

- Bug fixes
  - `scripts/skills/effects/ssu_earth_hammer_effect.nut`

- Fixed it applying to all weapons including ranged - Breaky
  - `mod_sellswords/hooks/skills/perks/duelist.nut`

- Fixed a bad effect ID
  - `scripts/items/misc/anatomist/demon_alp_sequence_item.nut`

- Updated the twin cleaver skills
  - `scripts/skills/actives/twincleavers_1.nut`
  - `scripts/skills/actives/twincleavers_2.nut`

- Fixed bad icon call
  - `scripts/items/ammo/quiver_of_fire_arrows.nut`

- Added the Legendary Vampire weapon to Mastaba
  - `brushes/chiru_weapons.brush`
  - `gfx/chiru_weapons.png`
  - `gfx/ui/items/weapons/melee/ssu_bone_cleaver.png`
  - `gfx/ui/items/weapons/melee/ssu_bone_cleaver_70x70.png`
  - `scripts/items/weapons/special/ssu_legendary_cleaver.nut`
  - `scripts/items/weapons/special/ssu_legendary_sword.nut`
  - `scripts/skills/actives/ssu_bone_cleaver_flurry.nut`
  - `scripts/skills/actives/ssu_bone_cleaver_slash.nut`
  - `scripts/skills/actives/ssu_bone_cleaver_swing.nut`
  - `scripts/skills/effects/ssu_bone_cleaver_effect.nut`
  - `mod_sellswords/hooks/events/events/legends/legend_mummy_enter_event.nut`

- Actually fixed crRA this time
  - `scripts/skills/perks/perk_crReachadvantage.nut`
  - `scripts/skills/effects/crReachadvantage_effect.nut`


-----------------------------------------------------------------------------------------------------

## 7.2.5

- Updated the ice Legendary to an Axe, keeping the old sword there til a new version to make it save compatible
  - `brushes/chiru_weapons.brush`
  - `gfx/chiru_weapons.png`
  - `gfx/skills/ssu_ice_round_swing.png`
  - `gfx/skills/ssu_ice_split_man.png`
  - `gfx/skills/ssu_ice_split_shield.png`
  - `gfx/ui/icons/legendary_weapon.png`
  - `gfx/ui/items/weapons/melee/ssu_ice_axe.png`
  - `gfx/ui/items/weapons/melee/ssu_ice_axe_70x70.png`
  - `mod_sellswords/hooks/events/events/dlc4/location/tundra_elk_destroyed_event.nut`
  - `scripts/items/weapons/special/ssu_legendary_axe.nut`
  - `scripts/skills/effects/ssu_ice_axe_effect.nut`

- Made Reproach 2h and gave all the skills it gains the lightning effect
  - `gfx/ui/items/weapons/melee/ssu_lightning_sword.png`
  - `gfx/ui/items/weapons/melee/ssu_lightning_sword_70x70.png`
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_boss.nut`
  - `mod_sellswords/hooks/skills/actives/slash_lightning.nut`
  - `scripts/items/weapons/special/ssu_legendary_sword.nut`
  - `scripts/skills/effects/ssu_ice_axe_effect.nut`
  - `scripts/skills/effects/ssu_lightning_sword_effect.nut`

- Added the Legendary Dryad weapon
  - `gfx/skills/earth_hammer_smite.png`
  - `gfx/skills/earth_hammer_smite_bw.png`
  - `gfx/skills/ssu_earth_shatter.png`
  - `gfx/skills/ssu_earth_split_shield.png`
  - `gfx/ui/items/weapons/melee/ssu_earth_hammer.png`
  - `gfx/ui/items/weapons/melee/ssu_earth_hammer_70x70.png`
  - `scripts/items/weapons/special/ssu_legendary_hammer.nut`
  - `scripts/skills/actives/earth_hammer_smite_skill.nut`
  - `scripts/skills/effects/ssu_earth_hammer_effect.nut`

- Updated Obsidian Dagger and made it worthy of being a Legendary
  - `mod_sellswords/hooks/events/events/dlc2/witchhut_destroyed_event.nut`
  - `scripts/items/weapons/special/ssu_legendary_dagger.nut`
  - `scripts/skills/effects/ssu_obsidian_dagger_effect.nut`

- Fixed crreachadvantage tooltip - Rygar
  - `mod_sellswords/config/strings.nut`

- Adjusted heavy pick stats a little, was overperforming
  - `scripts/items/weapons/heavy_mining_pick.nut`

- Fixed a bug with crRA
  - `scripts/skills/perks/perk_crReachadvantage.nut`

- Fixed a contract bug and added categories
  - `scripts/contracts/contracts/destroy_rebellions_contract.nut`
  - `scripts/contracts/contracts/explore_treasures_contract.nut`
  - `scripts/contracts/contracts/purge_infection_contract.nut`

- Fixed bad hook call
  - `mod_sellswords/hooks/entity/tactical/enemies/goblin_ambusher.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/goblin_fighter.nut`


-----------------------------------------------------------------------------------------------------

## 7.2.4

- Fixed crRA not existing unless you had PTR
  - `mod_sellswords/hooks/config/z_perks_tree_weapons.nut`

- Fixed a mistake and added null check - Rygar
  - `mod_sellswords/hooks/skills/perks/perk_legend_full_force.nut`

- Swapped ice sword skills from 1h mastery to 2h mastery
  - `scripts/skills/actives/ice_slash.nut`
  - `scripts/skills/actives/ice_swing.nut`

- Added debilitate tooltip hook
  - `mod_sellswords/hooks/config/strings.nut`


-----------------------------------------------------------------------------------------------------

## 7.2.3

- Updated for damage to only increase with melee weapons - Rygar
  - `mod_sellswords/hooks/skills/perks/perk_legend_full_force.nut`

- Updated perk strings - Rygar
  - `mod_sellswords/config/strings.nut`
  - `mod_sellswords/hooks/config/strings.nut`

- Updated the descriptions to clarify they don't stack with other movement skill cost reductions
  - `mod_sellswords/hooks/skills/effects/goblin_grunt_potion_effect.nut`
  - `scripts/items/misc/anatomist/goblin_sequence_item.nut`

- Fixed bad tooltips for the SSU contracts
  - `scripts/contracts/contracts/destroy_rebellions_contract.nut`
  - `scripts/contracts/contracts/explore_treasures_contract.nut`
  - `scripts/contracts/contracts/purge_infection_contract.nut`

- Fixed the Reach Advantage perk and effect
  - `scripts/skills/effects/crReachadvantage_effect.nut`
  - `scripts/skills/perks/perk_crReachadvantage.nut`


-----------------------------------------------------------------------------------------------------

## 7.2.2

- Added the new heavy pickaxe to pickaxe spec
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_pickaxe_damage.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_pickaxe_skill.nut`

- Updated strings - Rygar
  - `mod_sellswords/config/strings.nut`


-----------------------------------------------------------------------------------------------------

## 7.2.1

- Updated a bad pathing hook which was causing unlogged crashes
  - `mod_sellswords/hooks/hooks_humans.nut`


-----------------------------------------------------------------------------------------------------

## 7.2.0

- Updated all perk strings to include colors for skills, perks, and status effects - Rygar
  - `mod_sellswords/config/strings.nut`
  - `mod_sellswords/hooks/config/strings.nut`

- Deleted some redundant hooks
  - `mod_sellswords/hooks/skills/actives/legend_eat_pie_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_eat_porridge_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_eat_pudding_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_eat_rations_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_drink_beer_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_drink_heartwood_sap_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_drink_hexe_ichor_potion_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_drink_mead_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_drink_skin_ghoul_blood_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_drink_stollwurm_blood_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_drink_wine_skill.nut`

- Added new 2h mining pickaxe and hooks to the background and marketplace for it
  - `brushes/chiru_weapons.brush`
  - `gfx/chiru_weapons.png`
  - `gfx/ui/items/weapons/melee/two_handed_miners_pick.png`
  - `gfx/ui/items/weapons/melee/two_handed_miners_pick_70x70.png`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/marketplace_building.nut`
  - `mod_sellswords/hooks/skills/backgrounds/miner_background.nut`
  - `scripts/items/weapons/heavy_mining_pick.nut`

- Added new gfx for the arrow\bolt update
  - `gfx/skills/phantom_strike_effect.png`
  - `gfx/ui/items/ammo/quiver_bleed.png`
  - `gfx/ui/items/ammo/quiver_bleed_empty.png`
  - `gfx/ui/items/ammo/quiver_bleedbolts.png`
  - `gfx/ui/items/ammo/quiver_bleedbolts_empty.png`
  - `gfx/ui/items/ammo/quiver_fire.png`
  - `gfx/ui/items/ammo/quiver_fire_empty.png`
  - `gfx/ui/items/ammo/quiver_firebolts.png`
  - `gfx/ui/items/ammo/quiver_firebolts_empty.png`
  - `gfx/ui/items/ammo/quiver_ice.png`
  - `gfx/ui/items/ammo/quiver_ice_empty.png`
  - `gfx/ui/items/ammo/quiver_icebolts.png`
  - `gfx/ui/items/ammo/quiver_icebolts_empty.png`
  - `gfx/ui/items/ammo/quiver_phantom.png`
  - `gfx/ui/items/ammo/quiver_phantom_empty.png`
  - `gfx/ui/items/ammo/quiver_phantombolts.png`
  - `gfx/ui/items/ammo/quiver_phantombolts_empty.png`
  - `gfx/ui/items/ammo/quiver_poison.png`
  - `gfx/ui/items/ammo/quiver_poison_empty.png`
  - `gfx/ui/items/ammo/quiver_poisonbolts.png`
  - `gfx/ui/items/ammo/quiver_poisonbolts_empty.png`

- Edited hooks relating to the new arrow\bolt update
  - `mod_sellswords/config/ammo_types.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/desert_stalker.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/free_company_crossbow.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/master_archer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/mercenary_ranged.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_arbalester.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/fletcher_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/marketplace_building.nut`
  - `mod_sellswords/hooks/skills/actives/aimed_shot.nut`
  - `mod_sellswords/hooks/skills/actives/legend_cascade_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_piercing_bolt.nut`
  - `mod_sellswords/hooks/skills/actives/quick_shot.nut`
  - `mod_sellswords/hooks/skills/actives/shoot_bolt.nut`

- Editing SSU entities
  - `scripts/entity/tactical/humans/crArbalester_guest.nut`
  - `scripts/entity/tactical/humans/crBanditArbalester.nut`
  - `scripts/entity/tactical/humans/crBarbarianArbalester.nut`
  - `scripts/entity/tactical/humans/crMercenaryranged.nut`
  - `scripts/entity/tactical/humans/crSellsword_Ranger.nut`

- Adding the new arrows, bolts, and their accompanying effects
  - `scripts/items/ammo/quiver_of_bleeding_arrows.nut`
  - `scripts/items/ammo/quiver_of_bleeding_bolts.nut`
  - `scripts/items/ammo/quiver_of_fire_arrows.nut`
  - `scripts/items/ammo/quiver_of_fire_bolts.nut`
  - `scripts/items/ammo/quiver_of_freezing_arrows.nut`
  - `scripts/items/ammo/quiver_of_freezing_bolts.nut`
  - `scripts/items/ammo/quiver_of_phantom_arrows.nut`
  - `scripts/items/ammo/quiver_of_phantom_bolts.nut`
  - `scripts/items/ammo/quiver_of_poisoned_arrows.nut`
  - `scripts/items/ammo/quiver_of_poisoned_bolts.nut`
  - `scripts/skills/effects/flaming_arrows_effect.nut`
  - `scripts/skills/effects/phantom_strike_effect.nut`

- Updated conflicts
  - `scripts/!mods_preload/mod_sellswords.nut`


-----------------------------------------------------------------------------------------------------

## 7.1.0

- Fixed bad hook - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_legend_favoured_enemy_master_archer.nut`


-----------------------------------------------------------------------------------------------------

## 7.0.8

- Fixed Pitchfork Spec applying to things that weren't Polearms
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_pitchfork_damage.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_pitchfork_skill.nut`

- Added Grand Slam clause to all the hooked Polearm skills
  - `mod_sellswords/hooks/skills/actives/batter_skill.nut`
  - `mod_sellswords/hooks/skills/actives/crumble_skill.nut`
  - `mod_sellswords/hooks/skills/actives/demolish_armor_skill.nut`
  - `mod_sellswords/hooks/skills/actives/hook.nut`
  - `mod_sellswords/hooks/skills/actives/knock_over_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_voulge_cleave.nut`
  - `mod_sellswords/hooks/skills/actives/legend_voulge_decapitate.nut`
  - `mod_sellswords/hooks/skills/actives/prong_skill.nut`
  - `mod_sellswords/hooks/skills/actives/rupture.nut`
  - `mod_sellswords/hooks/skills/actives/split_shield.nut`
  - `mod_sellswords/hooks/skills/actives/strike_skill.nut`
  - `scripts/skills/actives/cr_hook_skill.nut`
  - `scripts/skills/actives/crstrike.nut`

- Fixed a fix I already fixed
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_woodsman.nut`

- Cleaned up the SSU contracts and added the new Legends descriptors for contracts
  - `scripts/ambitions/...` (deleted)
  - `scripts/contracts/contracts/destroy_rebellions_contract.nut`
  - `scripts/contracts/contracts/explore_treasures_contract.nut`
  - `scripts/contracts/contracts/named_sword_contract.nut` (deleted)
  - `scripts/contracts/contracts/purge_infection_contract.nut`

- Fixed bad pathing
  - `mod_sellswords/config/sequence_logic.nut`

- Fixed bad function stuff - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_last_stand.nut`

- Updated tooltips
  - `mod_sellswords/hooks/config/strings.nut`

- Fixed double application of hitchance malus for polearms in melee when not specialized - Breaky
  - `mod_sellswords/hooks/skills/actives/legend_halberd_smite_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_ranged_flail_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_ranged_lash_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_voulge_decapitate.nut`
  - `mod_sellswords/hooks/skills/actives/legend_voulge_cleave.nut`


-----------------------------------------------------------------------------------------------------

## 7.0.7

- Fixed some hooks being naughty
  - `mod_sellswords/hooks/entity/world/settlements/buildings/alchemist_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/arena_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/armorsmith_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/marketplace_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/marketplace_oriental_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/weaponsmith_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/weaponsmith_oriental_building.nut`

- Fixed a bad ptr hook - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_last_stand.nut`

- Added duelist logic according to perk description - Breaky
  - `mod_sellswords/hooks/skills/perks/duelist.nut`


-----------------------------------------------------------------------------------------------------

## 7.0.6

- Fixed missing bracket on if statement - Breaky
  - `mod_sellswords/hooks/skills/actives/legend_gruesome_feast.nut`

- Fixed bad old-hook call - Breaky
  - `mod_sellswords/hooks/skills/actives/legend_halberd_smite_skill.nut`
  - `mod_sellswords/hooks/skills/actives/split_man.nut`


-----------------------------------------------------------------------------------------------------

## 7.0.5

- Added null check
  - `mod_sellswords/hooks/skills/effects/serpent_potion_effect.nut`

- Fixed Gruesome Feast trying to lower the mood of enemies - Breaky
  - `mod_sellswords/hooks/skills/actives/legend_gruesome_feast.nut`

- Fixed typo - Breaky
  - `scripts/contracts/contracts/destroy_rebellions_contract.nut`

- Removed redundant code - Breaky
  - `mod_sellswords/hooks/skills/actives/footwork.nut`
  - `mod_sellswords/hooks/skills/actives/legend_bandage.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_evasion.nut`
  - `mod_sellswords/hooks/skills/perks/perk_rotation.nut`

- Fixed the FE Archer perk that had shit moved with 18.2.7 - Breaky
  - `mod_sellswords/hooks/skills/perks/perk_legend_favoured_enemy_master_archer.nut`


-----------------------------------------------------------------------------------------------------

## 7.0.4

- Refractored and MH
  - `mod_sellswords/hooks/skills/perks/perk_legend_full_force.nut`

- Fixed accidently crashing the game on kill
  - `mod_sellswords/hooks/skills/effects/legend_knockback_prepared_effect.nut`

- Fixed another crash related to not having null checks (ty Rygar)
  - `mod_sellswords/hooks/skills/effects/unhold_potion_effect.nut`


-----------------------------------------------------------------------------------------------------

## 7.0.3

- Fixed bad original function calls
  - `mod_sellswords/hooks/entity/tactical/humans/assassin.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_champion.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_chosen.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_madman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/bounty_hunter_ranged.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/desert_devil.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/desert_stalker.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/executioner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/free_company_archer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/free_company_archer_low.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/free_company_billman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/free_company_crossbow.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/free_company_footman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/free_company_infantry.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/free_company_leader.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/free_company_leader_low.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/free_company_longbow.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/free_company_pikeman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/free_company_slayer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/free_company_spearman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/free_company_spearman_low.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/gladiator.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/gunner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/hedge_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_noble_fencer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_noble_halberdier.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_noble_slinger.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_farmhand.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_miner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_monk.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_poacher.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_squire.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_witchhunter.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_woodsman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/mercenary_ranged.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/militia_veteran.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_arbalester.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_billman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_footman.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_greatsword.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_sergeant.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/nomad_cutthroat.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/nomad_leader.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/nomad_outlaw.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/oathbringer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/officer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/standard_bearer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/swordmaster.nut`


-----------------------------------------------------------------------------------------------------

## 7.0.2

- Updated a couple bad calls
  - `mod_sellswords/hooks/skills/effects/orc_young_potion_effect.nut`
  - `scripts/items/misc/anatomist/goblin_sequence_item.nut`
  - `scripts/items/misc/anatomist/orc_sequence_item.nut`
  - `scripts/items/misc/anatomist/orc_warlord_sequence_item.nut`

- Adjusted the text
  - `scripts/items/misc/ssu_ap_potion_item.nut`

- Fixed the fact I didn't add the new Sequence mod config to the mod's stored values
  - `scripts/!mods_preload/mod_sellswords.nut`


-----------------------------------------------------------------------------------------------------

## 7.0.1

- Updated PTR conflict
  - `mod_sellswords/hooks/skills/traits/huge_trait.nut`


-----------------------------------------------------------------------------------------------------

## 7.0.0

- Added FB incompat to conflict list
  - `scripts/!mods_preload/mod_sellswords.nut`

- Updated to Modern Hooks
  - `mod_sellswords/hooks/...`
  - `mod_sellswords/config/z_background_perks.nut`

- Added a README for the git\ppl
  - `README.md`

- Updated to MH and made all Polearm weapon attacks benefit from Polearm Mastery
  - `mod_sellswords/hooks/skills/actives/batter_skill.nut`
  - `mod_sellswords/hooks/skills/actives/crumble_skill.nut`
  - `mod_sellswords/hooks/skills/actives/demolish_armor_skill.nut`
  - `mod_sellswords/hooks/skills/actives/knock_over_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_ranged_lash_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_ranged_flail_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_voulge_decapitate.nut`
  - `mod_sellswords/hooks/skills/actives/legend_voulge_cleave.nut`
  - `mod_sellswords/hooks/skills/actives/prong_skill.nut`
  - `mod_sellswords/hooks/skills/actives/rupture.nut`
  - `mod_sellswords/hooks/skills/actives/strike_skill.nut`

- Updated to MH and reworked the mechanic and syntax
  - `mod_sellswords/hooks/skills/perks/perk_legend_escape_artist.nut`

- Updated a clause for Battleheart with the movement based moral checks
  - `mod_sellswords/hooks/entity/tactical/actor.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_battleheart.nut` (deleted)
  - `mod_sellswords/hooks_ptr/skills/backgrounds/legend_lonewolf_background.nut`

- Updated a few typos and some descriptions
  - `mod_sellswords/hooks/config/strings.nut`

- Updated a null value
  - `scripts/skills/perks/perk_crrangedskill.nut`

- Net stuff cleanup
  - `mod_sellswords/hooks/scripts/items/tools/throwing_net.nut` (deleted)
  - `mod_sellswords/hooks/scripts/items/tools/reinforced_throwing_net.nut` (deleted)
  - `mod_sellswords/hooks/skills/effects/net_effect.nut`
  - `scripts/skills/actives/throw_net_free.nut`

- Added fat penalty reduction to the Huge trait
  - `mod_sellswords/hooks/skills/traits/huge_trait.nut`

- Added a couple perks that it should really have
  - `mod_sellswords/hooks/skills/backgrounds/legend_ranger_commander_background.nut`

- Added a throwing weapon perk to their tree
  - `gfx/ui/perks/crHybridization.png`
  - `gfx/ui/perks/crHybridization_bw.png`
  - `mod_sellswords/config/y_perk_defs.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_weapons.nut`
  - `scripts/skills/perks/perk_crhybridization.nut`

- Bleed changes and fixes
  - `mod_sellswords/hooks/config/tactical_entity_common.nut`
  - `mod_sellswords/hooks/skills/effects/bleeding_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_graze_prepared_effect.nut`
  - `mod_sellswords/hooks/skills/effects/legend_skin_ghoul_blood_effect.nut`
  - `mod_sellswords/hooks_ptr/skills/perks/perk_ptr_internal_hemorrhage.nut`
  - `scripts/skills/perks/perk_crFoB.nut`
  - `scripts/skills/perks/perk_crPerseverance.nut`

- Updated bad pathing issues
  - `scripts/items/legend_armor/plate/cr_named_heraldic_mail.nut`
  - `scripts/items/legend_armor/plate/cr_named_noble_mail_armor.nut`
  - `scripts/items/legend_armor/plate/cr_named_plated_mail_hauberk.nut`
  - `scripts/items/legend_armor/plate/cr_named_sellswords_armor.nut`

- Updated bad values
  - `gfx/ui/items/helmets/inventory_legend_helmet_barbarian_berserker_01.png` (needed variant tag)
  - `scripts/items/legend_helmets/top/legend_helmet_barbarian_berserker.nut`

- Updated the AP values to +25% from +15%, looking for feedback on this though
  - `mod_sellswords/hooks/items/ammo/legend_armor_piercing_arrows.nut`
  - `mod_sellswords/hooks/items/ammo/legend_armor_piercing_bolts.nut`
  - `mod_sellswords/hooks/items/ammo/legend_large_armor_piercing_arrows.nut`
  - `mod_sellswords/hooks/items/ammo/legend_large_armor_piercing_bolts.nut`

- Updated and fixed calls
  - `mod_sellswords/hooks/skills/actives/legend_sling_heavy_stone_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_staff_bash.nut`
  - `mod_sellswords/hooks/skills/actives/legend_staff_knock_out.nut`

- Updated both the Reach Advantage perk and the associated effect
  - `scripts/skills/effects/crReachadvantage_effect.nut`
  - `scripts/skills/perks/perk_crReachadvantage.nut`

- Updated Barb and Orc weapons, their names and file locations, as-well-as adding a new 2h Orc sword
  - `brushes/chiru_orcs.brush`
  - `gfx/chiru_orcs.png`
  - `gfx/entity_crorc.png` (deleted)
  - `gfx/ui/items/weapons/melee/cr_orc_sword.png`
  - `gfx/ui/items/weapons/melee/cr_orc_sword_70x70.png`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_behemoth.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_berserker.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_warlord.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_warrior.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_young.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_champion.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_chosen.nut`
  - `scripts/entity/tactical/enemies/crGoblinwarrior.nut`
  - `scripts/entity/tactical/enemies/crOrcVanguard.nut`
  - `scripts/entity/tactical/enemies/crOrcWarlock.nut`
  - `scripts/entity/tactical/humans/crBarbarianKing.nut`
  - `scripts/entity/tactical/humans/crBarbarianZerker_High.nut`
  - `scripts/entity/tactical/humans/crBarbarianZerker_Low.nut`
  - `scripts/entity/tactical/humans/crImmortal.nut`
  - `scripts/entity/tactical/humans/crSellsword.nut`
  - `scripts/entity/tactical/humans/crSlayer.nut`
  - `scripts/items/weapons/barbarians/crbarbarian_hammer.nut`
  - `scripts/items/weapons/barbarians/crbarbarian_mace.nut`
  - `scripts/items/weapons/barbarians/twinaxes_t1.nut`
  - `scripts/items/weapons/barbarians/twinaxes_t2.nut`
  - `scripts/items/weapons/barbarians/twinaxes_t3.nut`
  - `scripts/items/weapons/barbarians/twincleavers_t1.nut`
  - `scripts/items/weapons/barbarians/twincleavers_t2.nut`
  - `scripts/items/weapons/greenskins/cr_goblin_axe.nut`
  - `scripts/items/weapons/greenskins/cr_orc_mace.nut`
  - `scripts/items/weapons/greenskins/cr_orc_spear.nut`
  - `scripts/items/weapons/greenskins/cr_orc_staff.nut`
  - `scripts/items/weapons/greenskins/cr_orc_sword.nut`
  - `scripts/items/weapons/named/cr_named_orc_mace_2h.nut`

- Adding a new end-game AP potion
  - `gfx/ui/items/consumables/vial_red_01.png`
  - `scripts/crafting/blueprints/gain_ap_potion_blueprint.nut`
  - `scripts/items/misc/ssu_ap_potion_item.nut`

- Deleted due to reworked potions
  - `mod_sellswords/hooks/items/misc/...`

- New gfx for Legendary Beast potions
  - `gfx/ui/items/consumables/potion_demon.png`
  - `gfx/ui/items/consumables/potion_greenwood.png`
  - `gfx/ui/items/consumables/potion_redback.png`
  - `gfx/ui/items/consumables/potion_rock.png`
  - `gfx/ui/items/consumables/potion_skin.png`
  - `gfx/ui/items/consumables/potion_stoll.png`
  - `gfx/ui/items/consumables/potion_white_direwolf.png`
  - `gfx/ui/items/consumables/vial_red_01.png`

- Added Sequence functions and configs
  - `mod_sellswords/config/sequence_logic.nut`

- `mod_sellswords/hooks/ai/tactical/agents/bandit_melee_agent.nut`
- `mod_sellswords/hooks/ai/tactical/agents/bounty_hunter_melee_agent.nut`
- `mod_sellswords/hooks/ai/tactical/agents/military_melee_agent.nut`

- `mod_sellswords/hooks/entity/tactical/enemies/alp.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/bandit_leader.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/bandit_raider.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/bandit_raider_low.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/direwolf.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/ghoul.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/goblin.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/goblin_leader.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/legend_bandit_veteran.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/legend_bandit_warlord.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/legend_demon_alp.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/legend_demon_hound.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/legend_greenwood_schrat.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/legend_mummy_heavy.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/legend_mummy_queen.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_behemoth.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_elite.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/legend_redback_spider.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/legend_rock_unhold.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/legend_skin_ghoul.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/legend_stollwurm.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/legend_vampire_lord.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/legend_white_direwolf.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/lindwurm.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/orc_berserker.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/orc_warlord.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/orc_warrior.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/orc_warrior_low.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/orc_young.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/sand_golem.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/schrat.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/serpent.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/skeleton_boss.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/skeleton_heavy.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/skeleton_heavy_bodyguard.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/spider.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/unhold.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/vampire.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/wolf.nut`
- `mod_sellswords/hooks/entity/tactical/enemies/zombie_betrayer.nut`

- `mod_sellswords/hooks/entity/tactical/humans/barbarian_champion.nut`
- `mod_sellswords/hooks/entity/tactical/humans/barbarian_chosen.nut`
- `mod_sellswords/hooks/entity/tactical/humans/barbarian_madman.nut`
- `mod_sellswords/hooks/entity/tactical/humans/bounty_hunter_ranged.nut`
- `mod_sellswords/hooks/entity/tactical/humans/desert_devil.nut`
- `mod_sellswords/hooks/entity/tactical/humans/desert_stalker.nut`
- `mod_sellswords/hooks/entity/tactical/humans/executioner.nut`
- `mod_sellswords/hooks/entity/tactical/humans/gladiator.nut`
- `mod_sellswords/hooks/entity/tactical/humans/gunner.nut`
- `mod_sellswords/hooks/entity/tactical/humans/hedge_knight.nut`
- `mod_sellswords/hooks/entity/tactical/humans/knight.nut`
- `mod_sellswords/hooks/entity/tactical/humans/legend_noble_fencer.nut`
- `mod_sellswords/hooks/entity/tactical/humans/legend_noble_halberdier.nut`
- `mod_sellswords/hooks/entity/tactical/humans/legend_noble_slinger.nut`
- `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_farmhand.nut`
- `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_miner.nut`
- `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_monk.nut`
- `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_poacher.nut`
- `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_witchhunter.nut`
- `mod_sellswords/hooks/entity/tactical/humans/legend_peasant_woodsman.nut`
- `mod_sellswords/hooks/entity/tactical/humans/master_archer.nut`
- `mod_sellswords/hooks/entity/tactical/humans/mercenary_ranged.nut`
- `mod_sellswords/hooks/entity/tactical/humans/militia_veteran.nut`
- `mod_sellswords/hooks/entity/tactical/humans/noble_arbalester.nut`
- `mod_sellswords/hooks/entity/tactical/humans/noble_billman.nut`
- `mod_sellswords/hooks/entity/tactical/humans/noble_footman.nut`
- `mod_sellswords/hooks/entity/tactical/humans/noble_greatsword.nut`
- `mod_sellswords/hooks/entity/tactical/humans/noble_sergeant.nut`
- `mod_sellswords/hooks/entity/tactical/humans/nomad_cutthroat.nut`
- `mod_sellswords/hooks/entity/tactical/humans/nomad_leader.nut`
- `mod_sellswords/hooks/entity/tactical/humans/nomad_outlaw.nut`
- `mod_sellswords/hooks/entity/tactical/humans/oathbringer.nut`
- `mod_sellswords/hooks/entity/tactical/humans/officer.nut`
- `mod_sellswords/hooks/entity/tactical/humans/standard_bearer.nut`
- `mod_sellswords/hooks/entity/tactical/humans/swordmaster.nut`
- `mod_sellswords/hooks/entity/tactical/player.nut`

- `mod_sellswords/hooks/entity/world/settlements/buildings/alchemist_building.nut`
- `mod_sellswords/hooks/items/misc/anatomist/anatomist_potion_item.nut`
- `mod_sellswords/hooks/scenarios/world/anatomists_scenario.nut`

- `mod_sellswords/hooks/skills/actives/legend_gruesome_feast.nut`

- `mod_sellswords/hooks/skills/backgrounds/anatomist_background.nut`

- `mod_sellswords/hooks/skills/effects/alp_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/ancient_priest_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/direwolf_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/fallen_hero_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/geist_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/goblin_grunt_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/goblin_overseer_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/honor_guard_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/hyena_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/lindwurm_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/nachzehrer_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/necrosavant_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/orc_berserker_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/orc_warlord_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/orc_warrior_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/orc_young_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/schrat_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/serpent_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/skeleton_warrior_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/unhold_potion_effect.nut`
- `mod_sellswords/hooks/skills/effects/wiederganger_potion_effect.nut`
- `mod_sellswords/hooks/skills/perks/perk_legend_escape_artist.nut`
- `mod_sellswords/hooks/skills/perks/perk_legend_favoured_enemy_master_archer.nut`

- `mod_sellswords/hooks_ptr/skills/perks/perk_ptr_know_their_weakness.nut`

- `scripts/ai/tactical/behaviors/ai_gruesome_feast_sequence.nut`
- `scripts/crafting/blueprints/gain_ap_potion_blueprint.nut`
- `scripts/entity/tactical/humans/crBanditleaderwolf.nut`
- `scripts/entity/tactical/humans/crBanditSergeant.nut`
- `scripts/entity/tactical/humans/crBanditZweihander.nut`
- `scripts/entity/tactical/humans/crBarbarianChampionhigh.nut`
- `scripts/entity/tactical/humans/crBarbarianKing.nut`
- `scripts/entity/tactical/humans/crBarbarianZerker_High.nut`
- `scripts/entity/tactical/humans/crBarbarianZerker_Low.nut`
- `scripts/entity/tactical/humans/crBarbarianZweihander.nut`
- `scripts/entity/tactical/humans/crBarbhunter.nut`
- `scripts/entity/tactical/humans/crBaron.nut`
- `scripts/entity/tactical/humans/crBaron02.nut`
- `scripts/entity/tactical/humans/crDesperado.nut`
- `scripts/entity/tactical/humans/crDesperado_High.nut`
- `scripts/entity/tactical/humans/crDesperado_Low.nut`
- `scripts/entity/tactical/humans/crDesperado_Weak.nut`
- `scripts/entity/tactical/humans/crHashshashin.nut`
- `scripts/entity/tactical/humans/crHashshashin_High.nut`
- `scripts/entity/tactical/humans/crHashshashin_Low.nut`
- `scripts/entity/tactical/humans/crHedgeKnight.nut`
- `scripts/entity/tactical/humans/crKnight.nut`
- `scripts/entity/tactical/humans/crLindwurm_slayer.nut`
- `scripts/entity/tactical/humans/crMercenaryranged.nut`
- `scripts/entity/tactical/humans/crOathbringer.nut`
- `scripts/entity/tactical/humans/crPeasantminstrel.nut`
- `scripts/entity/tactical/humans/crSellsword.nut`
- `scripts/entity/tactical/humans/crSellsword_Banner.nut`
- `scripts/entity/tactical/humans/crSellsword_Elite.nut`
- `scripts/entity/tactical/humans/crSellsword_Lieutenant.nut`
- `scripts/entity/tactical/humans/crSellsword_Polearm.nut`
- `scripts/entity/tactical/humans/crSellsword_Ranger.nut`
- `scripts/entity/tactical/humans/crSellsword_Sergeant.nut`
- `scripts/entity/tactical/humans/crSellsword_Tank.nut`
- `scripts/entity/tactical/humans/crSellswordveteran.nut`
- `scripts/entity/tactical/humans/crSellswordveteran_Polearm.nut`
- `scripts/entity/tactical/humans/crSellswordveteran_Ranger.nut`
- `scripts/entity/tactical/humans/crSellswordveteran_Tank.nut`
- `scripts/entity/tactical/humans/crSlayer.nut`
- `scripts/entity/tactical/humans/crSquire.nut`
- `scripts/entity/tactical/humans/crSquire_normal.nut`
- `scripts/entity/tactical/humans/crSquireFencer.nut`
- `scripts/entity/tactical/humans/crStandardbearer.nut`

- `scripts/items/misc/anatomist/alp_sequence_item.nut`
- `scripts/items/misc/anatomist/demon_alp_sequence_item.nut`
- `scripts/items/misc/anatomist/direwolf_sequence_item.nut`
- `scripts/items/misc/anatomist/goblin_sequence_item.nut`
- `scripts/items/misc/anatomist/greenwood_schrat_sequence_item.nut`
- `scripts/items/misc/anatomist/lindwurm_sequence_item.nut`
- `scripts/items/misc/anatomist/nachzehrer_sequence_item.nut`
- `scripts/items/misc/anatomist/necrosavant_lord_sequence_item.nut`
- `scripts/items/misc/anatomist/necrosavant_sequence_item.nut`
- `scripts/items/misc/anatomist/orc_sequence_item.nut`
- `scripts/items/misc/anatomist/orc_warlord_sequence_item.nut`
- `scripts/items/misc/anatomist/redback_sequence_item.nut`
- `scripts/items/misc/anatomist/rock_unhold_sequence_item.nut`
- `scripts/items/misc/anatomist/schrat_sequence_item.nut`
- `scripts/items/misc/anatomist/serpent_sequence_item.nut`
- `scripts/items/misc/anatomist/skin_ghoul_sequence_item.nut`
- `scripts/items/misc/anatomist/stollwurm_sequence_item.nut`
- `scripts/items/misc/anatomist/unhold_sequence_item.nut`
- `scripts/items/misc/anatomist/webknecht_sequence_item.nut`
- `scripts/items/misc/anatomist/white_direwolf_sequence_item.nut`

- `scripts/items/misc/anatomist/crdemonalp_potion_item.nut` (deleted v)
- `scripts/items/misc/anatomist/crdemonhound_potion_item.nut`
- `scripts/items/misc/anatomist/crfallenbetrayer_potion_item.nut`
- `scripts/items/misc/anatomist/crgreenschrat_potion_item.nut`
- `scripts/items/misc/anatomist/crleaderhexe_potion_item.nut`
- `scripts/items/misc/anatomist/crnecrosavantlord_potion_item.nut`
- `scripts/items/misc/anatomist/crorcbehemoth_potion_item.nut`
- `scripts/items/misc/anatomist/crorcelite_potion_item.nut`
- `scripts/items/misc/anatomist/crreadbackwebknecht_potion_item.nut`
- `scripts/items/misc/anatomist/crrockunhold_potion_item.nut`
- `scripts/items/misc/anatomist/crskinnachzehrer_potion_item.nut`
- `scripts/items/misc/anatomist/crstollwurm_potion_item.nut`
- `scripts/items/misc/anatomist/crwhitedirewolf_potion_item.nut`
- `scripts/items/misc/anatomist/crzombieswordmaster_potion_item.nut` (everything upto here)

- `scripts/items/misc/ssu_ap_potion_item.nut`

- `scripts/skills/actives/howl_player.nut`
- `scripts/skills/effects/player_levitate.nut`
- `scripts/skills/racial/direwolf_player_racial.nut`

Wow, that was a lot huh?  
It definitely took a while to get it all working so hopefully it's something that people enjoy using, although any feedback, positive or negative, will be listened to regarding this new system.  
While this isn't the all inclusive list, it covers pretty much everything that was added with the Sequence overhaul. (A few deleted files aren't listed but Abyss can figure that one out)  
This is essentially a comprehensive overhaul of the old potion system that the Anatomist Origin had.  
Sequences are reworked potions, slightly stronger on average but you're limited to a single Sequence per bro.  
Beware! Enemies can also have Sequences, although the chance is fairly low. If you're not a fan I added an option to disable it for enemies in the mod configs.  
You obtain these by either buying them at Alchemists or from having an Anatomist in your roster.  
Each Anatomist will increase the odds at harvesting a Sequence from a suitable slain enemy.  
Playing the Anatomist Origin will not only double that chance overall, but also provides each bro you recruit with the Resilient perk, perfect for any aspiring mutants.  
Hopefully with this in place, the game should feel a little different if you decide to pursue mutations.  
If you don't, then if you disable the option for enemies to spawn with them, the gameplay shouldn't be affected in any major way.  
Hopefully you all enjoy the update <3


-----------------------------------------------------------------------------------------------------

## 6.5.4

- Bad sloppy Emo
  - `mod_sellswords/hooks/skills/perks/perk_legend_balance.nut`


-----------------------------------------------------------------------------------------------------

## 6.5.3

- Added a null check on entities
  - `mod_sellswords/hooks/skills/actives/disarm_skill.nut`

- Added MA spec to maintain consistency
  - `mod_sellswords/hooks/skills/backgrounds/legend_assassin_commander_background.nut`

- Did a complete rewrite to the Breditor hooks, much nicer now
  - `mod_sellswords/load.nut`
  - `mod_sellswords/hooks_breditor`
  - `ui/mods/mod_ssu_breditor_add_on.js`
  - `ui/mods/mod_nggh_breditor_add_on.js`
  - `ui/mods/mod_ptr_breditor_add_on.js`
  - `ui/mods/mod_ptr_and_nggh_breditor_add_on.js`

- Updated some weird values
  - `mod_sellswords/hooks/skills/perks/perk_legend_balance.nut`


-----------------------------------------------------------------------------------------------------

## 6.5.2

- Updated a few typos and incorrect values
  - `mod_sellswords/hooks/config/strings.nut`

- Updated the tooltip and some bad values
  - `scripts/skills/actives/break_free_skill.nut`

- Made sure the weapon types now appear
  - `mod_sellswords/hooks/items/weapons/scimitar.nut`
  - `mod_sellswords/hooks/items/weapons/oriental/two_handed_scimitar.nut`
  - `mod_sellswords/hooks/items/weapons/oriental/saif.nut`
  - `mod_sellswords/hooks/items/weapons/oriental/two_handed_saif.nut`

- Edited the ammo stats, was the same as the Advanced Firelance for some reason
  - `mod_sellswords/hooks/items/weapons/oriental/firelance.nut`


-----------------------------------------------------------------------------------------------------

## 6.5.1

- Fixed the armour pen not existing
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_knife_skill.nut`


-----------------------------------------------------------------------------------------------------

## 6.5.0

- Moved to Modern Hooks
  - `scripts/!mods_preload/mod_sellswords.nut`

- Removed redundant Sprint hook (Perk is now coupled with climb into Athlete)
  - `mod_sellswords/hooks/skills/perks/perk_sprint.nut` (deleted)

- Fixed a bad thing that was causing crashes
  - `scripts/skills/effects/crmeleeskill_effect.nut`
  - `scripts/skills/perks/perk_crmeleeskill.nut`

- Made all four of the 1h\2h southern swords both Sword and Cleaver weapon types
  - `mod_sellswords/hooks/items/weapons/scimitar.nut`
  - `mod_sellswords/hooks/items/weapons/oriental/two_handed_scimitar.nut`
  - `mod_sellswords/hooks/items/weapons/oriental/saif.nut`
  - `mod_sellswords/hooks/items/weapons/oriental/two_handed_saif.nut`

- Did some reshuffling to account for modern hooks and the new layout for perks and their strings
  - `mod_sellswords/config/strings.nut`
  - `mod_sellswords/config/y_perk_defs.nut`
  - `mod_sellswords/config/z_background_perks.nut`
  - `mod_sellswords/config/z_perks_tree_magic.nut`
  - `mod_sellswords/config/z_perks_tree_special_no_ptr.nut`

- Updated the tooltips to match Rygar's new tooltip rework (This is amazing btw, ty Rygar)
  - `mod_sellswords/config/strings.nut`
  - `mod_sellswords/hooks/config/strings.nut`

- Fixed a real bad error, I wonder how nobody ever noticed it lmao
  - `mod_sellswords/hooks/skills/perks/perk_last_stand.nut`

- Fixed an issue with the AP refund if you had the Smashing Shields perk
  - `mod_sellswords/hooks/skills/actives/split_shield.nut`

- Fixed a hook not functioning as intended
  - `mod_sellswords/hooks/skills/effects/legend_knockback_prepared_effect.nut` (new)
  - `scripts/skills/effects/cr_smackdown_effect.nut` (also new)

- Updated the effect not removing itself after battle
  - `scripts/skills/effects/cr_clarity_effect.nut`

- Updated an outdated hook system
  - `mod_sellswords/hooks/skills/perks/perk_legend_blend_in.nut`

- Fixed an oversight with an Unarmed Mastery interaction
  - `mod_sellswords/hooks/skills/perks/perk_legend_unarmed_training.nut`

- Updated the skill not attacking if the target was already stunned + cleanup
  - `scripts/skills/actives/zcr_charge.nut`

- Swapped the skill around a bit to work a little different to before
  - `scripts/skills/perks/perk_crrangedskill.nut`

- Updated the syntax and a clause for bleed immune units still getting bled
  - `scripts/skills/perks/perk_crPerseverance.nut`

- Updated the syntax and values associated
  - `scripts/skills/perks/perk_crHonorheritage.nut`

- Removed the old level 18 system, and implemented a kills for refund approach instead
  - `mod_sellswords/hooks/config/z_legends_fav_enemies.nut`
  - `mod_sellswords/hooks/skills/legend_favoured_enemy_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_favoured_enemy_master_archer.nut`

- Cleaned up tooltips
  - `mod_sellswords/hooks/skills/actives/chop.nut`

- Moved to legend_armor and renamed them for easier file management
  - `gfx/ui/items/armor/...`

- Moved some to legend_helmets and renamed them for easier file management
  - `gfx/ui/items/helmets/...`

- `gfx/chiru_equipment.png`
- `brushes/chiru_equipment.brush`
- `scripts/items/legend_armor/plate/cr_emperors_armor.nut`
- `scripts/items/legend_armor/plate/cr_lindwurm_armor.nut`
- `scripts/items/legend_armor/plate/cr_named_lindwurm_armor.nut`
- `scripts/items/legend_armor/plate/cr_mountain_armor.nut`
- `scripts/items/legend_armor/plate/cr_named_mountain_armor.nut`
- `scripts/items/legend_armor/plate/cr_skin_armor.nut`
- `scripts/items/legend_armor/plate/cr_named_skin_armor.nut`

- `scripts/items/legend_armor/plate/cr_named_heraldic_mail.nut`
- `scripts/items/legend_armor/plate/cr_named_noble_mail_armor.nut`
- `scripts/items/legend_armor/plate/cr_named_plated_mail_hauberk.nut`
- `scripts/items/legend_armor/plate/cr_named_sellswords_armor.nut`

- `scripts/items/legend_armor/plate/cr_adorned_heavy_plate.nut`
- `scripts/items/legend_armor/plate/cr_adorned_mail_shirt.nut`
- `scripts/items/legend_armor/plate/cr_adorned_warriors_plate.nut`

- `scripts/items/legend_armor/plate/cr_leather_lamellar_harness_heavy_rotten.nut`
- `scripts/items/legend_armor/plate/cr_leather_lamellar_heavy_rotten.nut`

- `scripts/items/legend_armor/chain/cr_armor_hauberk_sleevless_named.nut`

- Updated nomenclature for clarity and cleaned up syntax
  - `scripts/items/legend_helmets/helm/cr_lindwurm_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_named_lindwurm_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_mountain_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_named_mountain_helmet.nut`


-----------------------------------------------------------------------------------------------------

## 6.4.13

- Updated the value string I forgot to put in
  - `scripts/items/misc/cr_pack.nut`

- Forgot to fix the Lindwurm craftables
  - `scripts/crafting/blueprints/cr_lindwurm_helmet_layered_blueprint.nut`

- Should have the calc properly fixed this time (ty SoS)
  - `mod_sellswords/hooks/skills/perks/perk_nimble.nut`


-----------------------------------------------------------------------------------------------------

## 6.4.12

- Fixed overlay error
  - `scripts/items/weapons/longsword03.nut`

- Removed the 0 wage cost for all recruits that comes with playing Lone Wolf
  - `scripts/scenarios/world/lone_wolf_easy_scenario.nut`

- Updated the player party visual, was getting issues with the player icon flickering between dryad and human
  - `scripts/scenarios/world/ssu_dryad_scenario.nut`

- Deleted redundant hooks
  - `mod_sellswords/hooks_ptr/skills/backgrounds/female_butcher_background.nut`
  - `mod_sellswords/hooks_ptr/skills/backgrounds/female_farmhand_background.nut`

- Reverted the PTR Hairsplitter nerf
  - `mod_sellswords/hooks_ptr/skills/perks/perk_legend_hair_splitter.nut`
  - `mod_sellswords/hooks_ptr/config/strings.nut`

- Updated an issue with the Nimble perk damage calculation
  - `mod_sellswords/hooks/skills/perks/perk_nimble.nut`


-----------------------------------------------------------------------------------------------------

## 6.4.11

- Same fix as the Armours had. Forgot to update helms too
  - `scripts/items/legend_helmets/helm/cr_mountain_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_named_mountain_helmet.nut`


-----------------------------------------------------------------------------------------------------

## 6.4.10

- Updated values and descriptions of the specialist ammo
  - `mod_sellswords/hooks/items/ammo/legend_large_broad_head_bolts.nut`
  - `mod_sellswords/hooks/items/ammo/legend_armor_piercing_arrows.nut`
  - `mod_sellswords/hooks/items/ammo/legend_armor_piercing_bolts.nut`
  - `mod_sellswords/hooks/items/ammo/legend_broad_head_arrows.nut`
  - `mod_sellswords/hooks/items/ammo/legend_broad_head_bolts.nut`
  - `mod_sellswords/hooks/items/ammo/legend_large_armor_piercing_arrows.nut`
  - `mod_sellswords/hooks/items/ammo/legend_large_armor_piercing_bolts.nut`
  - `mod_sellswords/hooks/items/ammo/legend_large_broad_head_arrows.nut`

- Updated pPromised Potential to always pass if it's the first perk taken, and always fail otherwise
  - `mod_sellswords/hooks_ptr/config/strings.nut`
  - `mod_sellswords/hooks_ptr/skills/perks/perk_ptr_promised_potential.nut`

- Adding support for missing female noble backgrounds
  - `mod_sellswords/config/background_perks.nut`


-----------------------------------------------------------------------------------------------------

## 6.4.9

- Fixed an issue with inflating the numbers on throwing mastery by 100% (this is bad)
  - `mod_sellswords/hooks/skills/perks/perk_mastery_throwing.nut`

- Updated a multiplier issue where a low day count for the bro would actually reduce the armour penetration
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_shortbow_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_sickle_skill.nut`

- Updated the strings to reflect the change, also removed some duped entries
  - `mod_sellswords/hooks/config/strings.nut`

- Updated an issue with the Nimble perk and double hook if user had PTR
  - `mod_sellswords/hooks/skills/perks/perk_nimble.nut`

- Updated numbers on unarmed training (ty Breaky)
  - `mod_sellswords/hooks/skills/perks/perk_legend_unarmed_training.nut`

- Added three new perks to the Zerker origin avatar (ty Breaky)
  - `mod_sellswords/hooks/skills/backgrounds/legend_berserker_commander_background.nut`


-----------------------------------------------------------------------------------------------------

## 6.4.8

- Forgot to add a null catch in case the user has no weapon or weapon breaks
  - `mod_sellswords/hooks_ptr/skills/perks/perk_ptr_fluid_weapon.nut`


-----------------------------------------------------------------------------------------------------

## 6.4.7

- Updated the specialist perks to make it clear that it's now time spent with company, and not overall days played
  - `mod_sellswords/hooks/config/strings.nut`


-----------------------------------------------------------------------------------------------------

## 6.4.6

- Fixed a local value that was incorrectly called
  - `mod_sellswords/hooks/skills/perks/perk_nimble.nut`

- Fixed a pathing issue for the trader backgrounds
  - `mod_sellswords/config/background_perks.nut`

- Fixed oversight with Arena building hook
  - `mod_sellswords/hooks/entity/world/settlements/buildings/arena_building.nut`

- Fixed the parameters being called incorrectly and the string for the perk
  - `mod_sellswords/hooks_ptr/config/strings.nut`
  - `mod_sellswords/hooks_ptr/skills/perks/perk_ptr_fluid_weapon.nut`


-----------------------------------------------------------------------------------------------------

## 6.4.5

- Fixed Nimble, but for REALLY real this time
  - `mod_sellswords/hooks/skills/perks/perk_nimble.nut`

- Fixed a function hook that was missing
  - `mod_sellswords/hooks/skills/backgrounds/legend_ranger_background.nut`


-----------------------------------------------------------------------------------------------------

## 6.4.4

- Fixed Nimble, but for real this time
  - `mod_sellswords/hooks/skills/perks/perk_nimble.nut`

- Fixed the extra bracket I put in like a dingus
  - `mod_sellswords/hooks/skills/backgrounds/legend_witch_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/swordmaster_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_ranger_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_ranger_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_noble_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_druid_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_assassin_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_berserker_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_crusader_commander_background.nut`


-----------------------------------------------------------------------------------------------------

## 6.4.3

- Fixed error in mathrand
  - `mod_sellswords/hooks/skills/perks/perk_nimble.nut`


-----------------------------------------------------------------------------------------------------

## 6.4.2

- Swapped back to regular hooks, forgot they were in modern
  - `mod_sellswords/hooks/skills/backgrounds/legend_witch_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/swordmaster_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_ranger_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_ranger_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_noble_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_druid_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_assassin_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_berserker_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_crusader_commander_background.nut`


-----------------------------------------------------------------------------------------------------

## 6.4.1

- Fixed a function error
  - `mod_sellswords/hooks_ptr/skills/perks/perk_ptr_fluid_weapon.nut`


-----------------------------------------------------------------------------------------------------

## 6.4.0

- Fixed a null call if the player wasn't in combat
  - `scripts/skills/perks/perk_crIronsideweak.nut`

- Updated an arguement call that was throwing errors
  - `scripts/items/legend_armor/plate/cr_named_mountain_armor.nut`
  - `scripts/items/legend_armor/plate/cr_mountain_armor.nut`

- Updated an incorrect multiplier (ty Breaky)
  - `mod_sellswords/hooks/skills/perks/perk_mastery_throwing.nut`

- Fixed Ranged Defense always rolling negative instead of positive (ty Breaky)
  - `mod_sellswords/hooks/skills/perks/perk_legend_balance.nut`

- Added a nimble specific for PTR hooks, for some reason it was under regular ones lmao
  - `mod_sellswords/hooks/skills/perks/perk_nimble.nut` (updated)
  - `mod_sellswords/hooks_ptr/skills/perks/perk_nimble.nut` (new)

- Updated to a cleaner hook and fixed the string for the skill
  - `mod_sellswords/hooks_ptr/config/strings.nut`
  - `mod_sellswords/hooks_ptr/skills/perks/perk_ptr_fluid_weapon.nut`

- Deleted all remnants of Rogue Mode in hopes that this sorts out the config errors
  - `scripts/skills/traits/cr_rogue_trait.nut`
  - `scripts/skills/traits/cr_rogue_mark_trait.nut`
  - `scripts/skills/racial/cr_rogue_champion_racial.nut`
  - `scripts/skills/effects/rogue_special_01_effect.nut`
  - `scripts/skills/effects/rogue_special_02_effect.nut`
  - `scripts/skills/backgrounds/cr_rogue_vanguard_background.nut`
  - `scripts/skills/backgrounds/cr_rogue_defender_background.nut`
  - `scripts/skills/backgrounds/cr_rogue_guard_background.nut`
  - `scripts/skills/backgrounds/cr_rogue_medic_background.nut`
  - `scripts/skills/backgrounds/cr_rogue_sniper_background.nut`
  - `scripts/skills/backgrounds/cr_rogue_specialist_background.nut`
  - `scripts/skills/backgrounds/cr_rogue_supporter_background.nut`
  - `scripts/items/weapons/special/cr_rogue_staff.nut`
  - `scripts/items/weapons/special/cr_rogue_axe.nut`
  - `scripts/items/weapons/special/cr_rogue_cleaver.nut`
  - `scripts/items/weapons/special/cr_rogue_hammer.nut`
  - `scripts/items/legend_armor/cloak/rogue_stollwurm_scales_upgrade.nut`
  - `scripts/items/legend_armor/armor_upgrades/rogue_white_wolf_pelt_upgrade.nut`
  - `scripts/entity/world/settlements/buildings/rogue_weaponsmith_oriental_building.nut`
  - `scripts/entity/world/settlements/buildings/rogue_alchemist_building.nut`
  - `scripts/entity/world/settlements/buildings/rogue_armorsmith_oriental_building.nut`
  - `scripts/entity/world/settlements/buildings/rogue_marketplace_oriental_building.nut`
  - `scripts/contracts/contracts/cr_rogue_arena_contract.nut`
  - `scripts/config/spawnlist_roguespecial.nut`
  - `scripts/config/spawnlist_rogue.nut`
  - `scripts/config/spawnlist_rogueE.nut`
  - `scripts/config/spawnlist_rogueH.nut`

- Modified various entities to reflect the changes
  - `mod_sellswords/config/chiru_helmets.nut`
  - `mod_sellswords/config/chiru_armors.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/skeleton_heavy_polearm.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/zombie_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/bandit_leader.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/goblin_ambusher.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/goblin_fighter.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/goblin_leader.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/goblin_wolfrider.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_bandit_warlord.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_behemoth.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_elite.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_vampire_lord.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/orc_warlord.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/swordmaster.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/assassin.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/barbarian_champion.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/desert_devil.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/desert_stalker.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/gunner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/hedge_knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/knight.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/master_archer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_greatsword.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/noble_sergeant.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/nomad_leader.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/officer.nut`
  - `mod_sellswords/hooks/skills/effects/bleeding_effect.nut`
  - `mod_sellswords/hooks/ui/screens/tooltip/tooltip_events.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/arena_building.nut`
  - `scripts/config/a_sellswords_global.nut`
  - `scripts/entity/tactical/enemies/crZombieswordmaster.nut`
  - `scripts/entity/tactical/enemies/crDeathknight.nut`
  - `scripts/entity/tactical/enemies/crFallenbetrayer.nut`
  - `scripts/entity/tactical/enemies/crOrcPackleader.nut`
  - `scripts/entity/tactical/enemies/crSkeleton.nut`
  - `scripts/entity/tactical/enemies/crSkeleton_pol.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_tank.nut`
  - `scripts/entity/tactical/humans/barbarian_dualwielder_t1.nut`
  - `scripts/entity/tactical/humans/crBarbarianKing.nut`
  - `scripts/entity/tactical/humans/crHedgeKnight.nut`
  - `scripts/entity/tactical/humans/crHonoraryknight.nut`
  - `scripts/entity/tactical/humans/crImmortal.nut`
  - `scripts/entity/tactical/humans/crKnight.nut`
  - `scripts/entity/tactical/humans/crOathbringer.nut`
  - `scripts/entity/tactical/humans/crSellswordelite.nut`
  - `scripts/entity/tactical/humans/crSellswordlieutenant.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran.nut`
  - `scripts/entity/tactical/humans/crSellswordveteranranger.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_pol.nut`

- Updated various entity nomenclature for future clarity
  - `scripts/entity/tactical/humans/crBarbarianZerker_High.nut` (previously DW'ers)
  - `scripts/entity/tactical/humans/crBarbarianZerker_Low.nut`
  - `scripts/entity/tactical/humans/crDesperado_High.nut`
  - `scripts/entity/tactical/humans/crDesperado_Low.nut`
  - `scripts/entity/tactical/humans/crDesperado_Weak.nut`
  - `scripts/entity/tactical/humans/crHashshashin_Low.nut`
  - `scripts/entity/tactical/humans/crHashshashin_High.nut`
  - `scripts/entity/tactical/humans/crSellsword_Tank.nut`
  - `scripts/entity/tactical/humans/crSellsword_Banner.nut`
  - `scripts/entity/tactical/humans/crSellsword_Elite.nut`
  - `scripts/entity/tactical/humans/crSellsword_Lieutenant.nut`
  - `scripts/entity/tactical/humans/crSellsword_Polearm.nut`
  - `scripts/entity/tactical/humans/crSellsword_Ranger.nut`
  - `scripts/entity/tactical/humans/crSellsword_Sergeant.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Polearm.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Tank.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_Ranger.nut`
  - `scripts/config/a_sellswords_global.nut`
  - `scripts/config/a_sellswords_spawn_troops_.nut`
  - `scripts/config/spawnlist_barbarians.nut`
  - `scripts/config/z_spawnlist_chiruunit.nut`
  - `scripts/config/z_spawnlist_enhancedunit.nut`
  - `mod_sellswords/hooks/config/z_legends_fav_enemies.nut`
  - `mod_sellswords/config/faction_sellswords.nut`
  - `scripts/entity/world/locations/crss_camp_location.nut`

- Updated some AI and renamed zerkers
  - `mod_sellswords/hooks/ai/tactical/behaivors/ai_rally.nut`
  - `scripts/ai/tactical/agents/barbarian_zerker_agent.nut`

- Updated and fix the syntax for the Specialist perk groups
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_woodaxe_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_butcher_damage.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_butcher_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_hammer_damage.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_hammer_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_knife_damage.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_knife_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_militia_damage.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_militia_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_ninetails_damage.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_ninetails_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_pickaxe_damage.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_pickaxe_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_pitchfork_damage.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_pitchfork_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_shortbow_damage.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_shortbow_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_shovel_damage.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_shovel_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_sickle_damage.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_sickle_skill.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_woodaxe_damage.nut`

- Pulled in Breaky's commander background patch
  - `mod_sellswords/hooks/skills/backgrounds/legend_witch_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_assassin_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_berserker_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_crusader_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_druid_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_noble_commander_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_ranger_background.nut`
  - `mod_sellswords/hooks/skills/backgrounds/legend_ranger_commander_background.nut`


-----------------------------------------------------------------------------------------------------

## 6.3.0

- Perk too strong, got nerfed
  - `mod_sellswords/hooks/config/strings.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_unarmed_training.nut`

- Temporary hook to fix Beast Slayer issue
  - `mod_sellswords/config/temp_world_state_hook.nut`
  - `mod_sellswords/hooks/scenarios/world/beast_hunters_scenario.nut`

- Changed the backpack again, works good now, promise
  - `gfx/ui/items/misc/cr_pack.png` (moved from accessory)
  - `mod_sellswords/hooks/entity/world/settlements/buildings/marketplace_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/marketplace_oriental_building.nut`
  - `scripts/items/misc/cr_pack.nut` (moved from accessory)

- Updated the Overwhelm active skill
  - `mod_sellswords/hooks/ai/tactical/behaivors/ai_attack_split.nut`
  - `mod_sellswords/hooks/ai/tactical/behaivors/ai_attack_swing.nut`
  - `mod_sellswords/hooks/skills/perks/perk_overwhelm.nut`
  - `scripts/skills/actives/cr_overwhelm_attack.nut` (was zcroverwhelming before)

- Updated various weapon gfx, alongside their brushes
  - `gfx/chiru_weapons.png`
  - `gfx/sellswords.png`
  - `brushes/chiru_weapons.brush`
  - `brushes/sellswords.brush`
  - `gfx/ui/items/weapons/melee/`
  - `gfx/ui/items/weapons/ranged/`
  - `scripts/items/weapons/advancedfirelance.nut`


-----------------------------------------------------------------------------------------------------

## 6.2.1

- Ok, this should be everything that required rogue mode, will do a more thorough cleanse tomorrow
  - `mod_sellswords/hooks/ambitions/ambition_manager.nut` (deleted)
  - `mod_sellswords/hooks/config/world_entity_common.nut`
  - `mod_sellswords/hooks/contracts/contract_manager.nut` (deleted)
  - `mod_sellswords/hooks/entity/tactical/actor.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_behemoth.nut`
  - `mod_sellswords/hooks/entity/tactical/enemies/legend_orc_elite.nut`
  - `mod_sellswords/hooks/entity/tactical/player.nut`
  - `mod_sellswords/hooks/entity/world/camp/buildings/training_building.nut` (deleted)
  - `mod_sellswords/hooks/entity/world/settlement.nut` (deleted)
  - `mod_sellswords/hooks/entity/world/settlements/city_state.nut` (deleted)
  - `mod_sellswords/hooks/events/event_manager.nut` (deleted)
  - `mod_sellswords/hooks/factions/faction_action.nut` (deleted)
  - `mod_sellswords/hooks/skills/backgrounds/character_background.nut`
  - `mod_sellswords/hooks/skills/traits/intensive_training_trait.nut` (deleted)
  - `scripts/entity/tactical/enemies/crOrcPackleader.nut`
  - `scripts/skills/racial/cr_rogue_champion_racial.nut`


-----------------------------------------------------------------------------------------------------

## 6.2.0

- Did some shuffling to make them fit better visually
  - `gfx/chiru_equipment.png`
  - `brushes/chiru_equipment.brush`
  - `gfx/ui/items/helmets/inventory_helmet_cr63.png`
  - `gfx/ui/items/helmets/inventory_helmet_cr61.png`

- Re-added the northern sling stun on head hits with staff stun mastery
  - `mod_sellswords/hooks/skills/actives/legend_sling_heavy_stone_skill.nut`

- Fixed a few null values that weren't searching correctly
  - `mod_sellswords/config/chiru_helmets.nut`
  - `mod_sellswords/config/chiru_armors.nut`

- No more naked Sellswords, if you see any mroe naked people, please let me know ty
  - `scripts/entity/tactical/humans/crSellswordveteran_tank.nut`
  - `scripts/entity/tactical/humans/crSellsword.nut`
  - `scripts/entity/tactical/humans/crSellsword_pol.nut`
  - `scripts/entity/tactical/humans/crSellsword_tank.nut`
  - `scripts/entity/tactical/humans/crSellswordlieutenant.nut`
  - `scripts/entity/tactical/humans/crSellswordsergeant.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran.nut`
  - `scripts/entity/tactical/humans/crSellswordveteran_pol.nut`

- Changed the backback to grant the Bags and Belts perk instead of an alternative version of it, this should ease bug issues
  - `scripts/items/accessory/cr_pack.nut`

- Updated backpack to be just a backpack, no more free sword, also removed the shadows since BB doesn't have them for items
  - `gfx/ui/items/accessory/cr_pack.png`

- Removed the option to start the Rogue stuff, will do a proper deep dive cleanout soon
  - `mod_sellswords/hooks/!mods_preload/legends_msu_settings.nut`
  - `scripts/events/events/rogue_intro_event.nut`
  - `scripts/scenarios/world/rogue_scenario.nut`


-----------------------------------------------------------------------------------------------------

## 6.1.5

- Updated some typos
  - `mod_sellswords/hooks/config/strings.nut`

- Updated a null clause that was causing issues
  - `scripts/skills/racial/dryad_racial.nut`

- Updated some bad values and make the location reveal itself when selected
  - `scripts/contracts/contracts/explore_treasures_contract.nut`

- Did some banner things, might revert later depending on feedback, we'll see
  - `gfx/sellswords.png`
  - `brushes/sellswords.brush`
  - `gfx/skills/active_banner_wave.png`
  - `gfx/skills/active_banner_wave_bw.png`
  - `mod_sellswords/hooks/items/tools/player_banner.nut`
  - `scripts/skills/actives/banner_wave.nut`
  - `scripts/skills/effects/valor_effect.nut`

- Fixed a bad hook
  - `mod_sellswords/hooks/skills/actives/sprint_skill_3.nut`


-----------------------------------------------------------------------------------------------------

## 6.1.4

- Did a reformat to both clean up the code and make it actually work as intended
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist...` (all of them)


-----------------------------------------------------------------------------------------------------

## 6.1.3

- Forgot to add the 'actor' as a localised value
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist...` (all of them)


-----------------------------------------------------------------------------------------------------

## 6.1.2

- They weren't redundant, added them back in :kekw:
  - `mod_sellswords/hooks/items/weapons/named/named_weapon.nut`
  - `mod_sellswords/hooks/items/shields/named/named_shield.nut`


-----------------------------------------------------------------------------------------------------

## 6.1.1

- Fixed an oversight that happened because I used an incorrect function call for the polearm clause
  - `scripts/skills/perks/perk_crGrandslam.nut`

- Removed redundant files that were conflicting with the new Legends named item changes
  - `mod_sellswords/hooks/items/weapons/named/named_weapon.nut`
  - `mod_sellswords/hooks/items/shields/named/named_shield.nut`

- Updated the specialist perks again due to an oversight when enemies obtained the perk
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist...` (all of them)


-----------------------------------------------------------------------------------------------------

## 6.1.0

- Finally got the helmet to a place where I'm happy with the art, only a single helm variant now but it fits in much better than the spiky one
  - `gfx/chiru_equipment.png`
  - `brushes/chiru_equipment.brush`
  - `scripts/items/legend_helmets/helm/cr_knightly_fullhelm.nut`
  - `gfx/ui/items/legend_helmets/icon_knightly_fullhelm_00.png`
  - `gfx/ui/items/legend_helmets/icon_knightly_fullhelm_01.png` (deleted)
  - `gfx/ui/items/legend_helmets/icon_knightly_fullhelm_02.png` (deleted)

- Updated some of the Dryad visuals, like making some entities smaller
  - `gfx/dryad_entities.png`
  - `brushes/dryad_entities.brush`

- Updated the rarity for the helmet, should be about as common as a named helmet now
  - `mod_sellswords/hooks/entity/world/settlements/buildings/armorsmith_building.nut`

- Fixed the Dryad Lindwurm not spawning the tail correctly due to incorrect file designation
  - `scripts/entity/tactical/enemies/dryad_lindy.nut`

- Moved and cleaned up a couple incorrect calls for a berserker helmet that I overlooked
  - `scripts/items/helmets/yemanrenkuangzhanshi_helmet.nut` (deleted)
  - `scripts/items/legend_helmets/top/legend_helmet_barbarian_berserker.nut`

- Should have fixed the Dryad heal crash, hopefully not buggo mode anymore
  - `scripts/skills/actives/natural_regrowth.nut`

- Fixed the tooltip being an armour call instead of a helmet one
  - `scripts/items/legend_helmets/vanity/dryad_mask.nut`

- Removed the duplicate training stats now that Legends has implemented it
  - `mod_sellswords/hooks/skills/traits/intensive_training_trait.nut`

- Updated the specialist perks to have their secondary effects increase, and now it's based on days the bro is with the company for and not overall playtime
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist...` (all of them)

- Updated Sundering Strikes hook
  - `mod_sellswords/hooks/skills/perks/perk_sundering_strikes.nut`

- Updated the descriptions for a few skills, mostly favoured enemy ones
  - `mod_sellswords/config/perk_defs.nut`
  - `mod_sellswords/hooks/config/strings.nut`

- Updated the Favoured Enemy perk hook
  - `mod_sellswords/hooks/hooks_favoured_enemy_perks.nut`

- Some edits to the Veteran class tags and Unarmed tree
  - `mod_sellswords/hooks/config/z_perks_tree_class.nut`

- Updated the one punch man perk to both renable it, and make it less OP than it was
  - `mod_sellswords/hooks/skills/perks/perk_legend_unarmed_training.nut`

- Fixed an oversight when you obtained Net Mastery
  - `mod_sellswords/hooks/skills/actives/throw_smoke_bomb_skill.nut`
  - `mod_sellswords/hooks/skills/actives/throw_fire_bomb_skill.nut`
  - `mod_sellswords/hooks/skills/actives/throw_daze_bomb_skill.nut`

- Updated the range on the Net Mastery versions of the Acid Flasks
  - `scripts/skills/actives/throw_acid_flask_pro.nut`
  - `scripts/skills/actives/throw_acid_flask_pro_02.nut`

- Fundemantally changed Grandslam, now the AP penalty is only increased by 1 but the splash damage is removed
  - `scripts/skills/perks/perk_crGrandslam.nut`

- Added the Special tree into the game without the dependancy on PTR
  - `mod_sellswords/config/perks_tree_special_no_ptr.nut`

- Added built in support for Breditor as well as MC compatibility, no longer need the MC bred patch unless you use PTR
  - `ui/mods/ssu_breditor_add_on.js`
  - `ui/mods/mod_nggh_breditor_add_on.js`
  - `mod_sellswords/hooks_breditor_MC`
  - `mod_sellswords/hooks_breditor`
  - `mod_sellswords/load.nut`
  - `scripts/!mods_preload/!register_mod_sellswords.nut`


-----------------------------------------------------------------------------------------------------

## 6.0.5

- Updated load order to require PTR 2.2.2
  - `scripts/!mods_preload/!register_mod_sellswords.nut`

- Updated Sato's old Barbute helm visuals
  - `gfx/chiru_equipment.png`
  - `brushes/chiru_equipment.brush`
  - `scripts/items/legend_helmets/helm/cr_knightly_fullhelm.nut`
  - `gfx/ui/items/legend_helmets/icon_knightly_fullhelm_00.png`
  - `gfx/ui/items/legend_helmets/icon_knightly_fullhelm_01.png`
  - `gfx/ui/items/legend_helmets/icon_knightly_fullhelm_02.png`
  - `gfx/ui/items/legend_helmets/icon_knightly_fullhelm_03.png` (deleted)
  - `gfx/ui/items/legend_helmets/icon_knightly_fullhelm_04.png` (deleted)
  - `gfx/ui/items/legend_helmets/icon_knightly_fullhelm_05.png` (deleted)

- Fixed a tooltip visual bug I overlooked and mountain helm visuals
  - `scripts/items/legend_helmets/helm/cr_lindwurm_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_mountain_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_named_lindwurm_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_named_mountain_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_ijirok_helmet.nut`

- Fixed icons, tooltips and tweaked values a little
  - `scripts/items/legend_armor/tabard/cr_horn_tabard.nut`
  - `gfx/ui/items/legend_armor/icon_kraken_tabard.png`
  - `gfx/ui/items/legend_armor/inventory_kraken_tabard.png`

- Effectively deleted the old Legend Kraken armour attachment to reduce confusion
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/chest/horn_plate_upgrade_blueprint.nut`

- Updated the values a little to balance it better
  - `scripts/items/accessory/cr_pack.nut`

- Added a new H2H hook which better reflects the SSU changes to unarmed
  - `mod_sellswords/hooks/skills/actives/hand_to_hand.nut`

- Nerfed Advanced Fire Lance, was a little OP with stats almost matching named weapon ones
  - `scripts/items/weapons/advancedfirelance.nut`

- Updated value since named was cheaper than the base
  - `scripts/items/weapons/named/named_northern_sling.nut`

- Fixed bunt visual error
  - `mod_sellswords/hooks/items/weapons/legend_longsword.nut`

- Added a small fat penalty to the weapon to line up with the high base stats typical of orc weapons
  - `scripts/items/weapons/orcspear.nut`

- Fixed unstoppable breaking when you take any damage
  - `mod_sellswords/hooks_ptr/skills/perks/perk_ptr_unstoppable.nut`

- Fixed tooltip for the effect
  - `mod_sellswords/hooks_ptr/skills/effects/ptr_arrow_to_the_knee_debuff_effect.nut`

- Hopefully fixed oversight for Grandslam causing crashes if multi-hit skills kill the target
  - `scripts/skills/perks/perk_crGrandslam.nut`

- Hopefully fixed Dryad heal
  - `scripts/skills/actives/natural_regrowth.nut`


-----------------------------------------------------------------------------------------------------

## 6.0.4

- Changed up the special tree a little, was fairly unintuitive code wise, cleaned that shit up a little (ty Necro)
  - `mod_sellswords/hooks_ptr/config/perks_tree_special.nut`

- Updated a few typos and continuity errors
  - `mod_sellswords/config/perk_defs.nut`
  - `mod_sellswords/hooks/config/strings.nut`

- `mod_sellswords/hooks/skills/perks/perk_legend_battleheart.nut`
- `scripts/skills/perks/perk_crmeleedefense.nut`


-----------------------------------------------------------------------------------------------------

## 6.0.3

- Updated them back to old names for perks to preserve save compatibility
  - `scripts/skills/perks/perk_crSpecialize_ha.nut`
  - `scripts/skills/perks/perk_crSpecialize_la.nut`
  - `scripts/skills/perks/perk_crSpecialize_ma.nut`


-----------------------------------------------------------------------------------------------------

## 6.0.2

- Forgot to add the new IsReinforced index to the net effect hook
  - `mod_sellswords/hooks/skills/effects/net_effect.nut`

- Playing around with some gfx, still a little too sloppy for my liking but it should better differenciate between bags now at a glance
  - `gfx/ui/items/accessory/cr_pack.png`

- Updated the visual offsets of the new mountain helmet alongside another I apparently missed
  - `gfx/ui/items/helmets/inventory_helmet_cr513.png`
  - `gfx/ui/items/helmets/inventory_helmet_cr74.png`

- Updated the Anchor icon to another that's more clear
  - `gfx/ui/perks/crAnchor.png`
  - `gfx/ui/perks/crAnchor_bw.png`

- Removed the old chiru_skills brush, updated a few of the mini skill icons, and incorporated it into the Sellswords one
  - `gfx/chiru_skills.png` (deleted)
  - `gfx/sellswords.png`
  - `brushes/chiru_skills.brush` (deleted)
  - `brushes/sellswords.brush`

- Updated various perk gfx
  - `gfx/ui/perks/haspecialize.png (renamed all armour files to crSpecialize_) v`
  - `gfx/ui/perks/haspecialize_bw.png`
  - `gfx/ui/perks/laspecialize.png`
  - `gfx/ui/perks/laspecialize_bw.png`
  - `gfx/ui/perks/maspecialize.png`
  - `gfx/ui/perks/maspecialize_bw.png (renamed all armour files to crSpecialize_) ^`
  - `gfx/ui/perks/crBackswing.png`
  - `gfx/ui/perks/crBackswing_bw.png`
  - `gfx/ui/perks/crbeforethestorm.png`
  - `gfx/ui/perks/crbeforethestorm_bw.png`
  - `gfx/ui/perks/crBlocknormal.png`
  - `gfx/ui/perks/crBlocknormal_bw.png`
  - `gfx/ui/perks/crBruiser.png`
  - `gfx/ui/perks/crBruiser_bw.png`
  - `gfx/ui/perks/crClarity.png`
  - `gfx/ui/perks/crClarity_bw.png`
  - `gfx/ui/perks/crFoB.png`
  - `gfx/ui/perks/crFoB_bw.png`
  - `gfx/ui/perks/crFurinkazan.png`
  - `gfx/ui/perks/crFurinkazan_bw.png`
  - `gfx/ui/perks/crGrandslam.png`
  - `gfx/ui/perks/crGrandslam_bw.png`
  - `gfx/ui/perks/crGuardian.png`
  - `gfx/ui/perks/crGuardian_bw.png`

- Updated the old spec files to these, kept the in-game IDs all the same, so should be save compatible
  - `scripts/skills/perks/perk_crSpecialize_ha.nut`
  - `scripts/skills/perks/perk_crSpecialize_la.nut`
  - `scripts/skills/perks/perk_crSpecialize_ma.nut`

- Updated the old 'hit cap breaking' special tree skill for something a little more unique
  - `scripts/skills/perks/perk_crmeleeskill.nut`
  - `scripts/skills/effects/crmeleeskill_effect.nut`
  - `mod_sellswords/config/perk_defs.nut`

- Added new MSU config so you can edit the CR of the Sellsword faction
  - `scripts/!mods_preload/!register_mod_sellswords.nut`

- Edited to support the new MSU config
  - `mod_sellswords/hooks/entity/world/entity_manager.nut`


-----------------------------------------------------------------------------------------------------

## 6.0.1

- More gfx updates and a little rearranging done to the Equipment and Sellsword brushes to better differentiate what goes where
  - `gfx/chiru_equipment.png`
  - `gfx/sellswords.png`
  - `brushes/chiru_equipment.brush`
  - `brushes/sellswords.brush`

- Added new version dependancies to make sure people aren't trying to fuck around with old PTRs or Legends
  - `scripts/!mods_preload/!register_mod_sellswords.nut`

- Renamed the mountain helmet UI icon to cr513 to match the same value that the brush has and saves me editing both of the new mountain helmets because I put the wrong number in
  - `gfx/ui/items/helmets/inventory_helmet_cr513.png`

- Copying the test version of Break Free into an overwrite location. Will remove when Legends updates
  - `scripts/skills/actives/break_free_skill.nut`


-----------------------------------------------------------------------------------------------------

## 6.0.0

- Removed since they kept causing needless issues
  - `mod_sellswords/hooks/events/events/dlc4/kings_guard_2_event.nut` (deleted)
  - `mod_sellswords/hooks/events/events/dlc8/disowned_noble_welcomed_back_event.nut` (deleted)
  - `mod_sellswords/hooks/events/events/dlc8/anatomist_helps_blighted_guy_2_event.nut` (deleted)

- Deleted the entire folder, all the contents are still saved, but they were causing issues and so I'm still holding off on a full update of the food system til Legends finalises what they want to do with it
  - `mod_sellswords/hooks/items/supplies/...` (deleted)

- Deleted a redundant hook due to new overhaul that Barcode did for the healing perks
  - `mod_sellswords/hooks/skills/perks/perk_legend_field_triage.nut` (deleted)

- Adding the SSU Ice Sword to the Ijirok rewards
  - `mod_sellswords/hooks/events/events/dlc4/location/tundra_elk_destroyed_event.nut`

- Fixed some more assignRandomEquipment functions that were missed in the previous changes to human entities (ty Barcode)
  - `mod_sellswords/hooks/entity/tactical/humans/executioner.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/master_archer.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/nomad_outlaw.nut`
  - `mod_sellswords/hooks/entity/tactical/humans/officer.nut`

- Added the ranged dodge for Escape Artist and a "IsReinforced" variable to support the new net changes
  - `scripts/skills/actives/throw_net_free.nut`

- Added the ranged dodge for Escape Artist and an rewrite of the "IsReinforced" check
  - `mod_sellswords/hooks/skills/actives/throw_net.nut`

- Updated equipment and sellsword brush
  - `gfx/chiru_equipment.png`
  - `gfx/sellswords.png`
  - `brushes/chiru_equipment.brush`
  - `brushes/sellswords.brush`

- Fixed the extra bag items being deleted when you unequipped the accessory. Updated the name, description, and brush visuals
  - `scripts/items/accessory/cr_pack.nut`
  - `gfx/ui/items/accessory/cr_pack.png`

- Cleaned up the hooks for the Marketplace buildings
  - `mod_sellswords/hooks/entity/world/settlements/buildings/marketplace_building.nut`
  - `mod_sellswords/hooks/entity/world/settlements/buildings/marketplace_oriental_building.nut`

- Added new MSU config so you can toggle the Sellsword faction
  - `scripts/!mods_preload/!register_mod_sellswords.nut`

- Edited to support the new MSU config
  - `mod_sellswords/hooks/entity/world/entity_manager.nut`

- Updated Primal Fear back into the Crossbow tree
  - `mod_sellswords/hooks_ptr/config/z_perks_tree_weapons.nut`

- Did a little fucking around with the beast armours, now you have a 25% chance to get a named version on each craft
  - `scripts/items/legend_armor/plate/cr_named_lindwurm_armor.nut`
  - `scripts/items/legend_armor/plate/cr_lindwurm_armor.nut`
  - `scripts/items/legend_armor/plate/cr_named_mountain_armor.nut`
  - `scripts/items/legend_armor/plate/cr_mountain_armor.nut`
  - `scripts/items/legend_armor/plate/cr_named_skin_armor.nut`
  - `scripts/items/legend_armor/plate/cr_skin_armor.nut`
  - `scripts/items/legend_helmets/helm/cr_named_lindwurm_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_lindwurm_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_named_mountain_helmet.nut`
  - `scripts/items/legend_helmets/helm/cr_mountain_helmet.nut`
  - `scripts/items/helmets/named/crlegend_mountain_helmet_named.nut` (deleted)
  - `scripts/items/armor/named/crlegend_armor_mountain_named.nut` (deleted)
  - `scripts/crafting/blueprints/cr_lindwurm_helmet_layered_blueprint.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/chest/legend_skin_armor_blueprint.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/chest/legend_lindwurm_armor_blueprint.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/chest/legend_mountain_armor_blueprint.nut`
  - `mod_sellswords/hooks/crafting/blueprints/mod_legend/armor/helmet/legend_mountain_helmet_layered_blueprint.nut`

- Cleaned up pretty much all the armour layers visually and removed a redundant Lindwurm layer
  - `gfx/ui/items/armor/...`
  - `gfx/ui/items/armor/icon_body_armor_cr82.png` (deleted)

- More cleaning, this time helmet layers
  - `gfx/ui/items/helmets/...`

- Edited a couple armour\helmet loadouts to match the new beast layered armour system
  - `mod_sellswords/config/chiru_armors.nut`
  - `mod_sellswords/config/chiru_helmets.nut`

- Updated with new lindwurm based kit
  - `mod_sellswords/hooks/events/events/dlc8/lindwurm_slayer_event.nut`

- Updated the SSU layered version of the Emperor's Armour from Black Monolith
  - `scripts/items/legend_armor/plate/cr_emperors_armor.nut`

- Updated the crAnchor entry to reflect the new values
  - `mod_sellswords/config/perk_defs.nut`

- Added a new Lindwurm Slayer enemy as an alternative way of armour aquisition
  - `scripts/entity/tactical/humans/crLindwurm_slayer.nut`
  - `scripts/config/a_sellswords_global.nut`
  - `scripts/config/a_sellswords_spawn_troops_.nut`
  - `scripts/config/z_spawnlist_enhancedunit.nu`
  - `mod_sellswords/config/faction_sellswords.nut`


-----------------------------------------------------------------------------------------------------

## 5.9.0

- Updated net perk strings to account for new changes
  - `mod_sellswords/hooks/config/strings.nut`

- Hooking new net changes, won't do anything once update comes
  - `mod_sellswords/hooks/items/tools/reinforced_throwing_net.nut`
  - `mod_sellswords/hooks/items/tools/throwing_net.nut`
  - `mod_sellswords/hooks/skills/actives/throw_net.nut`
  - `mod_sellswords/hooks/skills/effects/net_effect.nut`
  - `mod_sellswords/hooks/skills/perks/perk_legend_net_casting.nut`

- Re-fixed FoM
  - `mod_sellswords/hooks/skills/perks/perk_legend_freedom_of_movement.nut`


-----------------------------------------------------------------------------------------------------

## 5.8.9

- Updated various strings for perks
  - `mod_sellswords/hooks/config/strings.nut`

- Reworked various mid-battle healing skills (ty Barcode)
  - `mod_sellswords/hooks/skills/actives/bandage_ally_skill.nut`
  - `mod_sellswords/hooks/skills/actives/legend_bandage.nut`
  - `mod_sellswords/hooks/skills/actives/legend_field_repairs.nut`
  - `mod_sellswords/hooks/skills/actives/legend_field_triage.nut`

- New bandage effect (ty Barcode)
  - `scripts/skills/effects/cr_bandage_effect.nut`

- Various fixes for problematic perks (ty Barcode)
  - `mod_sellswords/hooks/skills/perks/perk_legend_freedom_of_movement.nut`
  - `mod_sellswords/hooks/skills/perks/perk_sundering_strikes.nut`


-----------------------------------------------------------------------------------------------------

## 5.8.8

- Added a new helmet layer
  - `gfx/sellswords.png`
  - `brushes/sellswords.brush`

- New helmet layer icons
  - `gfx/ui/items/legend_helmets/icon_knightly_fullhelm_05.png`
  - `gfx/ui/items/legend_helmets/icon_knightly_fullhelm_00.png`
  - `gfx/ui/items/legend_helmets/icon_knightly_fullhelm_01.png`
  - `gfx/ui/items/legend_helmets/icon_knightly_fullhelm_02.png`
  - `gfx/ui/items/legend_helmets/icon_knightly_fullhelm_03.png`
  - `gfx/ui/items/legend_helmets/icon_knightly_fullhelm_04.png`

- Said new helmet
  - `scripts/items/legend_helmets/helm/cr_knightly_fullhelm.nut`

- Added new helm to spawnlist for Armoursmiths
  - `mod_sellswords/hooks/entity/world/settlements/buildings/armorsmith_building.nut`

- Updated helmet spawnlist to account for new knight helm
  - `mod_sellswords/config/chiru_helmets.nut`

- Fixed fringe case crash (possibly)
  - `mod_sellswords/hooks/skills/effects/shieldwall_effect.nut`

- Fixed some other shit to do with a badly coded property
  - `scripts/entity/tactical/humans/crKnightcommander.nut`

- Fixed possible AC issue
  - `mod_sellswords/hooks/entity/tactical/player.nut`

- Updated equipment and perk spawns on human hooked entities (ty Barcode)
  - `tactical/enemies/legend_bandit_warlord.nut`
  - `tactical/enemies/bandit_leader.nut`
  - `tactical/enemies/bandit_raider.nut`
  - `tactical/enemies/bandit_raider_low.nut`
  - `tactical/enemies/legend_bandit_veteran.nut`
  - `tactical/humans/barbarian_champion.nut`
  - `tactical/humans/barbarian_chosen.nut`
  - `tactical/humans/desert_devil.nut`
  - `tactical/humans/gladiator.nut`
  - `tactical/humans/gunner.nut`
  - `tactical/humans/hedge_knight.nut`
  - `tactical/humans/knight.nut`
  - `tactical/humans/legend_noble_fencer.nut`
  - `tactical/humans/legend_noble_halberdier.nut`
  - `tactical/humans/legend_noble_slinger.nut`
  - `tactical/humans/legend_peasant_farmhand.nut`
  - `tactical/humans/legend_peasant_miner.nut`
  - `tactical/humans/legend_peasant_monk.nut`
  - `tactical/humans/legend_peasant_poacher.nut`
  - `tactical/humans/legend_peasant_witchhunter.nut`
  - `tactical/humans/legend_peasant_woodsman.nut`
  - `tactical/humans/militia_veteran.nut`
  - `tactical/humans/noble_arbalester.nut`
  - `tactical/humans/noble_billman.nut`
  - `tactical/humans/noble_footman.nut`
  - `tactical/humans/noble_greatsword.nut`
  - `tactical/humans/noble_sergeant.nut`
  - `tactical/humans/nomad_cutthroat.nut`
  - `tactical/humans/nomad_leader.nut`
  - `tactical/humans/oathbringer.nut`
  - `tactical/humans/standard_bearer.nut`
  - `tactical/humans/swordmaster.nut`


-----------------------------------------------------------------------------------------------------

## 5.8.7

- Fixed the issue of pots not replenishing after battles
  - `mod_sellswords/hooks/items/tools/holy_water_item.nut`
  - `mod_sellswords/hooks/items/tools/daze_bomb_item.nut`
  - `mod_sellswords/hooks/items/tools/fire_bomb_item.nut`
  - `mod_sellswords/hooks/items/tools/smoke_bomb_item.nut`


-----------------------------------------------------------------------------------------------------

## 5.8.6

- Gave Houndmaster tree the Summon Hound skill
  - `mod_sellswords/hooks/config/z_perks_tree_class.nut`

- Cleaned up config for the layered Legendary armours
  - `scripts/items/legend_armor/plate/cr_ijirok_armor.nut`
  - `scripts/items/legend_armor/plate/cr_emperors_armor.nut`
  - `scripts/items/legend_helmets/helm/cr_ijirok_helmet.nut`

- Adjusted a number of icons so that they face towards the left, basically just consistency stuff
  - `gfx/ui/orientation/`

- More re-usable pot stuff
  - `mod_sellswords/hooks/items/tools/holy_water_item.nut`
  - `mod_sellswords/hooks/items/tools/daze_bomb_item.nut`
  - `mod_sellswords/hooks/items/tools/fire_bomb_item.nut`
  - `mod_sellswords/hooks/items/tools/smoke_bomb_item.nut`

- Even more re-usable pot stuff
  - `mod_sellswords/hooks/skills/actives/throw_daze_bomb_skill.nut`
  - `mod_sellswords/hooks/skills/actives/throw_fire_bomb_skill.nut`
  - `mod_sellswords/hooks/skills/actives/throw_holy_water.nut`
  - `mod_sellswords/hooks/skills/actives/throw_smoke_bomb_skill.nut`


-----------------------------------------------------------------------------------------------------

## 5.8.5

- Fixed an oversight with the updated hooked method
  - `mod_sellswords/hooks_ptr/skills/perks/perk_ptr_weapon_master.nut`

- Updated the BH faction stuff, they should be a lot more reasonable now, with high end units only spawning once your combat rating is high enough to give them a challenge
  - `scripts/config/z_spawnlist_enhancedunit.nut`
  - `mod_sellswords/config/faction_sellswords.nut`
  - `mod_sellswords/hooks/entity/world/entity_manager.nut`

- Made the Oathbringer somewhat stronger, should be a lot closer to Hedgeknight stats now
  - `scripts/entity/tactical/humans/crOathbringer.nut`


-----------------------------------------------------------------------------------------------------

## 5.8.4

- Hooking throwables to be single use rechargable items like the Throwing Spear
  - `mod_sellswords/hooks/items/tools/holy_water_item.nut`
  - `mod_sellswords/hooks/skills/actives/throw_holy_water.nut`
  - `scripts/skills/actives/throw_holy_water_focus.nut`
  - `scripts/skills/actives/throw_holy_water_pro.nut`

- Fixed a bug with the modhook
  - `mod_sellswords/hooks_ptr/skills/perks/perk_ptr_weapon_master.nut`

- Updated Lookout perk strings
  - `mod_sellswords/hooks/config/strings.nut`

- Made the Unarmed Mastery perk to function as intended
  - `mod_sellswords/hooks/skills/perks/perk_mastery_fist.nut`

- Fixed incorrect weapon mastery index generation, was using the old defunct version instead of SSUs custom one
  - `scripts/entity/tactical/humans/crOathbringer.nut`


-----------------------------------------------------------------------------------------------------

## 5.8.3

- Added the missing leaves for the Dryad heal
  - `brushes/dryad_entities.brush`
  - `gfx/dryad_entities.png`

- Updated the icons for the Dryad's summoning skills
  - `gfx/skills/dryad_summon_wolf_sw.png`
  - `gfx/skills/dryad_summon_lindy.png`
  - `gfx/skills/dryad_summon_lindy_sw.png`
  - `gfx/skills/dryad_summon_snake.png`
  - `gfx/skills/dryad_summon_snake_sw.png`
  - `gfx/skills/dryad_summon_unhold.png`
  - `gfx/skills/dryad_summon_unhold_sw.png`
  - `gfx/skills/dryad_summon_wolf.png`


-----------------------------------------------------------------------------------------------------

## 5.8.2

- Needed to add new sellsword entity icons and the legendary Dryad location
  - `brushes/dryad_entities.brush`
  - `brushes/sellswords.brush`
  - `gfx/dryad_entities.png`
  - `gfx/sellswords.png`

- Added Dryad entities to spawnlists
  - `mod_sellswords/config/faction_sellswords.nut`
  - `scripts/config/a_sellswords_spawn_troops_.nut`
  - `scripts/config/a_sellswords_gobal.nut`
  - `scripts/config/z_spawnlist_dryad.nut`

- Moved all these to \scripts\entity\tactical\enemy\ to better format the mod directories, also changed some values around to balance the summons more effectively when playing the Dryad scenario
  - `scripts/entity/tactical/dryad_wolf.nut`
  - `scripts/entity/tactical/dryad_lindy.nut`
  - `scripts/entity/tactical/dryad_lindy_tail.nut`
  - `scripts/entity/tactical/dryad_snake.nut`
  - `scripts/entity/tactical/dryad_unhold.nut`

- Added new unit entries for the Dryads, placeholder atm
  - `scripts/entity/tactical/enemies/dryad_archer.nut`
  - `scripts/entity/tactical/enemies/dryad_shaman.nut`
  - `scripts/entity/tactical/enemies/dryad_warrior.nut`

- Changed the entity location to the new enemy directory
  - `scripts/skills/actives/summon_dryad_wolf.nut`
  - `scripts/skills/actives/summon_dryad_lindy.nut`
  - `scripts/skills/actives/summon_dryad_snake.nut`
  - `scripts/skills/actives/summon_dryad_unhold.nut`

- Added new enemy gfx icons
  - `gfx/ui/orientation/ss_oathbringer.png`
  - `gfx/ui/orientation/ss_dryad_archer.png`
  - `gfx/ui/orientation/ss_dryad_lindy.png`
  - `gfx/ui/orientation/ss_dryad_shaman.png`
  - `gfx/ui/orientation/ss_dryad_snake.png`
  - `gfx/ui/orientation/ss_dryad_unhold.png`
  - `gfx/ui/orientation/ss_dryad_warrior.png`
  - `gfx/ui/orientation/ss_dryad_wolf.png`


-----------------------------------------------------------------------------------------------------

## 5.8.1

- Added Dryad banners for their camps\roamers
  - `gfx/ui/banners/banner_dryad_01.png`
  - `gfx/ui/banners/banner_dryad_02.png`

- Added Orc Warlocks in high-end Orc roamers\camps
  - `scripts/config/spawnlist_orc.nut`


-----------------------------------------------------------------------------------------------------

## 5.8.0

- Added in hostile Oathbringers
  - `scripts/entity/tactical/humans/crOathbringer.nut`

- Added crOathbringer entry
  - `mod_sellswords/config/faction_sellswords.nut`
  - `scripts/config/a_sellswords_spawn_troops_.nut`
  - `scripts/config/a_sellswords_gobal.nut`
  - `scripts/config/spawnlist_roguespecial.nut`

- Added the Bounty Hunter spawnlist and faction
  - `mod_sellswords/hooks/entity/world/entity_manager.nut`

- Made adjustments to the MercenariesHIGH spawnlist to include BH and Oathtakers
  - `scripts/config/z_spawnlist_enhancedunit.nut`


-----------------------------------------------------------------------------------------------------

## 5.7.2

- Lowered the base armour the dryad wolf summon got, having 100 for both head and body was a little too much early game
  - `scripts/entity/tactical/dryad_wolf.nut`

- Fixed possible crash\softlock
  - `scripts/contracts/contracts/explore_treasures_contract.nut`

- Fixed possible crash\softlock, also fixed the perk giving a free extra base 50 damage to all calculations
  - `mod_sellswords/hooks/skills/perks/perk_legend_muscularity.nut`

- Deleted the hook as it caused issues with ambidex
  - `mod_sellswords/hooks/skills/actives/hand_to_hand.nut` (deleted)


-----------------------------------------------------------------------------------------------------

## 5.7.1

- `brushes/druid_ui.brush` (deleted)
- `brushes/druid_mod.brush` (deleted)
- `gfx/druid_ui.png` (deleted)
- `gfx/druid_mod.png` (deleted)

- Replaced old brush entities with new updated formating variants
  - `brushes/dryad_entities.brush`
  - `gfx/dryad_entities.png`

- Added a new mini buff icon
  - `scripts/skills/effects/forest_blessing_effect.nut`

- Updated Skullsplitter\crHackSPM description
  - `mod_sellswords/config/perk_defs.nut`

- Fixed error pertaining to the damage calculations when interfacing with the Skullsplitter\crHackSPM perk
  - `mod_sellswords/hooks/skills/actives/split_man.nut`


-----------------------------------------------------------------------------------------------------

## 5.7.0

- Fixed some soontm Legendary Sword stuff
  - `scripts/skills/actives/grass_slash.nut`

- Updated the AI behaviour in a couple places, typo'd some skills
  - `mod_sellswords/hooks/ai/tactical/behaivors/ai_attack_default.nut`

- Added some Dryad stuff, these are the hooks but there is over 200 new files so forgive me if I don't link each of them. I'm sure the only person that bothers to read these is Abyss and he's already working on integration for RotU. All future updates to Dryad stuff will be listed as usual
  - `mod_sellswords/config/dryad_armors.nut`
  - `mod_sellswords/config/dryad_sprite_table.nut`
  - `mod_sellswords/config/perk_defs.nut`
  - `mod_sellswords/config/z_perks_tree_magic.nut`
  - `mod_sellswords/config/ammo_types.nut`


-----------------------------------------------------------------------------------------------------

## 5.6.5

- Removed these hooks since they caused issues and cba to fix them (changing back to vanilla PTR values)
  - `mod_sellswords/hooks_ptr/skills/actives/ptr_swordmaster_versatile_swordsman_stance_reverse_grip_skill.nut`
  - `mod_sellswords/hooks_ptr/skills/actives/ptr_swordmaster_versatile_swordsman_stance_half_swording_skill.nut`
  - `mod_sellswords/hooks_ptr/skills/actives/ptr_swordmaster_versatile_swordsman_stance_meisterhau_skill.nut`

- Removed the PTRSwordmasterVersatileSwordsman entry (changing back to vanilla PTR values)
  - `mod_sellswords/hooks_ptr/config/strings.nut`

- Fixed a couple trees that didn't get Furinkazan
  - `mod_sellswords/config/background_perks.nut`

- Updated the hook to remove the old Muscularity formula
  - `mod_sellswords/hooks/skills/perks/perk_legend_muscularity.nut`

- Fixed Prisoner's Rush giving the values as Knife Fighting
  - `mod_sellswords/hooks/skills/perks/perk_legend_specialist_knife_skill.nut`

- Updated values
  - `mod_sellswords/hooks/items/ammo/legend_broad_head_arrows.nut`
  - `mod_sellswords/hooks/items/ammo/legend_broad_head_bolts.nut`
  - `mod_sellswords/hooks/items/ammo/legend_large_broad_head_arrows.nut`
  - `mod_sellswords/hooks/items/ammo/legend_large_broad_head_bolts.nut`

- Updated descriptions
  - `mod_sellswords/hooks/items/ammo/legend_armor_piercing_bolts.nut`
  - `mod_sellswords/hooks/items/ammo/legend_large_armor_piercing_arrows.nut`
  - `mod_sellswords/hooks/items/ammo/legend_large_armor_piercing_bolts.nut`

- Deleted as a hook, then made an override so it works with or without PTR
  - `mod_sellswords/hooks_ptr/skills/effects/ptr_armor_fatigue_recovery_effect.nut` (deleted)
  - `scripts/skills/effects/ptr_armor_fatigue_recovery_effect.nut`

- Added ptr_armor_fatigue_recovery_effect to player initialisation (does nothing if you have PTR)
  - `mod_sellswords/hooks/entity/tactical/actor.nut`

- Added the icon for ptr_armor_fatigue_recovery_effect (does nothing if you have PTR)
  - `gfx/skills/ptr_armor_fatigue_recovery_effect.png`


-----------------------------------------------------------------------------------------------------

## 5.6.4

- Fixed PTR perk call
  - `scripts/entity/tactical/enemies/crFallenbetrayer.nut`

- Adding new icons and sprites for the soontm Legendary Swords rework
  - `brushes/chiru_weapons.brush`
  - `gfx/chiru_weapons.png`
  - `gfx/ui/items/weapons/melee/grass_sword_70x70.png`
  - `gfx/ui/items/weapons/melee/grass_sword_70x140.png`
  - `gfx/ui/items/weapons/melee/ice_sword_70x70.png`
  - `gfx/ui/items/weapons/melee/ice_sword_70x140.png`
  - `gfx/skills/grass_riposte.png`
  - `gfx/skills/grass_riposte_sw.png`
  - `gfx/skills/grass_slash.png`
  - `gfx/skills/grass_slash_sw.png`
  - `gfx/skills/grass_swing.png`
  - `gfx/skills/grass_swing_sw.png`
  - `gfx/skills/ice_riposte.png`
  - `gfx/skills/ice_riposte_sw.png`
  - `gfx/skills/ice_slash.png`
  - `gfx/skills/ice_slash_sw.png`
  - `gfx/skills/ice_swing.png`
  - `gfx/skills/ice_swing_sw.png`

- The actual soontm Legendary Swords rework stuff
  - `scripts/skills/actives/grass_slash.nut`
  - `scripts/skills/actives/ice_slash.nut`
  - `scripts/skills/actives/ice_swing.nut`
  - `scripts/items/weapons/special/ssu_sword_grass.nut`
  - `scripts/items/weapons/special/ssu_sword_ice.nut`

- New file directory for soontm Legendary sword sounds
  - `sounds/combat/ice_sword_impact.wav`


-----------------------------------------------------------------------------------------------------

## 5.6.3

- Changed the shield value to 5 for painting to keep it consistent with the price of armour\helm paint prices
  - `mod_sellswords/hooks/ui/screens/world/modules/camp_screen/camp_painter_dialog_module.nut`

- Probably fixed an entity.setVariant error
  - `mod_sellswords/hooks/items/accessory/accessory_dog.nut`

- Updated Furinkazan description to include new Climb skill from Athlete
  - `mod_sellswords/config/perk_defs.nut`

- Added new file and hook for the Sprint replacement perk Athlete
  - `mod_sellswords/hooks/skills/perks/perk_legend_athlete.nut`

- Updated syntax
  - `mod_sellswords/hooks/skills/actives/sprint_skill_3.nut`

- Added new file and hook for the Sprint replacement perk Athlete which gives the Climb active
  - `mod_sellswords/hooks/skills/actives/legend_climb.nut`

- Updated both the Agile and Fast trees with the new Athlete and Quick Step perks
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`
  - `mod_sellswords/hooks_ptr/config/z_perks_tree_traits.nut`


-----------------------------------------------------------------------------------------------------

## 5.6.2

- Changed some values to better balance the availability of the new Legend base layers
  - `mod_sellswords/hooks/items/legend_armor/cloth/wanderers_coat.nut`
  - `mod_sellswords/hooks/items/legend_armor/cloth/legend_knightly_robe.nut`
  - `mod_sellswords/hooks/items/legend_armor/cloth/legend_gambeson_wolf.nut`

- Added the new Legend pauldrons to the Armorsmith spawnlist
  - `mod_sellswords/hooks/entity/world/settlements/buildings/armorsmith_building.nut`

- Fixed an oversight on the nomad ambusher call
  - `mod_sellswords/hooks/factions/actions/send_nomad_ambushers_action.nut`


-----------------------------------------------------------------------------------------------------

## 5.6.1

- Changed the "treature" to "treasure" in the contract description
  - `scripts/contracts/contracts/explore_treasures_contract.nut`

- Removed redundant files from the PTR hooks
  - `mod_sellswords/hooks_ptr/skills/backgrounds/female_butcher_background.nut`
  - `mod_sellswords/hooks_ptr/skills/backgrounds/female_disowned_noble_background.nut`
  - `mod_sellswords/hooks_ptr/skills/backgrounds/female_farmhand_background.nut`

- Added the crirresistibleimpulse to the perk trees generated on units that gain Adrenaline (Berserkers)
  - `mod_sellswords/config/background_perks.nut`

- Updated old nomenclature for weapons
  - `scripts/entity/tactical/humans/crBarbarianChampionhigh.nut`

- Updated 'Ambusher' spawn actions to the new timed spawning system
  - `mod_sellswords/hooks/factions/actions/send_bandit_ambushers_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_barbarian_ambushers_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_nomad_ambushers_action.nut`
  - `mod_sellswords/hooks/factions/actions/send_undead_ambushers_action.nut`


-----------------------------------------------------------------------------------------------------

## 5.6.0

- Added the PTR patch that was needed into the base mod, was too much hassle before
  - `mod_sellswords/config/a_ptr_player.nut`

- Removed the Female Background hooks as they no longer exist
  - `mod_sellswords/config/background_perks.nut`

- Fixed the onAnySkillUsed call
  - `mod_sellswords/hooks/skills/actives/legend_en_garde.nut`


-----------------------------------------------------------------------------------------------------

## 5.5.11

- Fixed Overwhelm being commented out
  - `mod_sellswords/hooks_ptr/config/z_perks_tree_traits.nut`

- Fixed MC dependancy oversight
  - `scripts/!mods_preload/!register_mod_sellswords.nut`

- Changed PTR icon changes
  - `scripts/skills/perks/perk_crBackswing.nut`

- Changed crBackswing perk name and description to better explain that it works for melee *and* ranged attacks
  - `mod_sellswords/config/perk_defs.nut`

- Changed perks to have new icons better differentiate from Exploit Opening\Feint
  - `gfx/ui/perks/crBackswing.png`
  - `gfx/ui/perks/crBackswing_bw.png`


-----------------------------------------------------------------------------------------------------

## 5.5.10

- Added a clause for PTR's Off-hand Training
  - `scripts/skills/actives/throw_net_free.nut`

- Fixed typos in unit names
  - `scripts/config/a_sellswords_gobal.nut`

- Fixed PTR perks being put into non-PTR skill containers
  - `scripts/entity/tactical/humans/crHonoraryknight.nut`
  - `scripts/entity/tactical/humans/crGuardsman.nut`


-----------------------------------------------------------------------------------------------------

## 5.5.9

- Fixed Overwhelm being commented out
  - `mod_sellswords/hooks_ptr/config/z_perks_tree_traits.nut`

Fixed MC dependancy oversight


-----------------------------------------------------------------------------------------------------

## 5.5.8

- Fixed up various PTR trees
  - `mod_sellswords/hooks_ptr/config/z_perks_tree_class.nut`
  - `mod_sellswords/hooks_ptr/config/z_perks_tree_traits.nut`

- Fixed up various Legends trees and added a much clearer method of documentation. Added various missing perks and a couple new ones
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`

- Deleted the perks_tree_class.nut and added the new z_perks_tree_class.nut inside the hooks folder for cleaner formatting
  - `mod_sellswords/config/perks_tree_class.nut`
  - `mod_sellswords/hooks/config/z_perks_tree_class.nut`


-----------------------------------------------------------------------------------------------------

## 5.5.7

- Deleted as feedback seemed geared towards having night battles stay darkened instead of being visually day time
  - `mod_sellswords/hooks/config/tactical.nut`

- Fixed the soloHedgeKnight World Spawn
  - `scripts/config/spawnlist_barbarians.nut`
  - `scripts/config/z_spawnlist_chiruunit.nut`

- Fixed the 'settlements' ID which was causing errors with the setLastSpawnTimeToNow function
  - `mod_sellswords/hooks/factions/actions/send_barbarian_ambushers_action.nut`

- Fixed an incorrect calling for a skill named addTreeOfEquippedWeapon instead of use the custom, non-ptr hook, ::Mod_Sellswords.HookHelper.addTreeOfEquippedWeapon
  - `scripts/entity/tactical/humans/crSquire_guest.nut`


-----------------------------------------------------------------------------------------------------

## 5.5.6

- Did an oopsie, all fixed now
  - `mod_sellswords/hooks/entity/world/settlements/buildings/arena_building.nut`


-----------------------------------------------------------------------------------------------------

## 5.5.5

- Adjusted Beast Slayers to have 10% worse prices instead of 20%. Adjusted Ranger Scenario to give everyone Pathfinder instead of just Ranger backgrounds. Adjusted Gladiator Scenario to give all new recruits the Throw Sand skill
  - `mod_sellswords/hooks/scenarios/world/beast_hunters_scenario.nut`
  - `mod_sellswords/hooks/scenarios/world/legends_rangers_scenario.nut`
  - `mod_sellswords/hooks/scenarios/world/gladiators_scenario.nut`

- Created a hook for the Throw Sand perk as base Legends has it formatted wrong
  - `mod_sellswords/hooks/skills/perks/perk_legend_throw_sand.nut`

- Hooked the throw_dirt_skill that the Throw Sand Perk gives
  - `mod_sellswords/hooks/skills/actives/throw_dirt_skill.nut`

- Improved perk description for Throw Sand
  - `mod_sellswords/hooks/config/strings.nut`

- Added the new Staff Swing to AI behaviour
  - `mod_sellswords/hooks/ai/tactical/behaivors/ai_attack_swing.nut`

- Added the new Staff Swing skill provided PTR isn't active in the mod list
  - `mod_sellswords/hooks/items/weapons/legend_staff.nut`
  - `mod_sellswords/hooks/items/weapons/legend_tipstaff.nut`
  - `mod_sellswords/hooks/items/weapons/legend_staff_vala.nut`
  - `mod_sellswords/hooks/items/weapons/legend_mystic_staff.nut`

- Added a new Arena system to stop the infinite run abuse. Now it saves up to 5 runs, ticking up by 1 available fight each day
  - `mod_sellswords/hooks/entity/world/settlements/buildings/arena_building.nut`

- Added a hook for the new Arena system
  - `mod_sellswords/hooks/ui/screens/tooltip/tooltip_events.nut`


-----------------------------------------------------------------------------------------------------

## 5.5.4

- Cleaned up the Orc Bone Staff sprite and added a bloodied version
  - `brushes/chiru_orcs.brush`

- Added new inventory and equipped sprites for the Orc Bone Staff
  - `gfx/ui/items/weapons/melee/bone_staff_70x70.png`
  - `gfx/ui/items/weapons/melee/bone_staff_70x140.png`

- Added the new sprites, changed the description from "bone stick" and changed the file name and all IDs to orc_staff
  - `scripts/items/weapons/guerdanfazhang.nut`

- Changed guerdanfazhang weapon entry to orc_staff
  - `scripts/entity/tactical/enemies/crOrcWarlock.nut`

- Created a new staff sweep active skill
  - `scripts/skills/actives/crstaff_sweep.nut`

- Added back Climb, Mind Over Body, Sprint, Anticipation, and Fortified Mind to their Perk trees
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`


-----------------------------------------------------------------------------------------------------

## 5.5.3

- Fucked up a symbol, blame Notepad++
  - `scripts/contracts/contracts/purge_infection_contract.nut`


-----------------------------------------------------------------------------------------------------

## 5.5.2

- Fixed the issue with Beast Slayers and Guildmasters by changing their perk to Net Repair. I'll revisit this in the future
  - `mod_sellswords/config/background_perks.nut`

- Cleaned up the dialogue significantly, will get around to the other contracts soon too
  - `scripts/contracts/contracts/purge_infection_contract.nut`


-----------------------------------------------------------------------------------------------------

## 5.5.1

- Fixed the Adrenaline string. Changed Assassin perk from Knife Spec to Opportunist
  - `mod_sellswords/config/background_perks.nut`

- Deleted the string hook as it's now redundant
  - `mod_sellswords/hooks/skills/actives/perfect_focus.nut`


-----------------------------------------------------------------------------------------------------

## 5.5.0

- Added unique perks which come pre-selected to each background
  - `mod_sellswords/config/background_perks.nut`


-----------------------------------------------------------------------------------------------------

## 5.4.16

- Deleted as redundant without PTR despite hooking without it
  - `mod_sellswords/hooks/skills/effects/perfect_focus_effect.nut`

- Added the "stuns turn into a daze" effect back to Steel Brow
  - `mod_sellswords/hooks/skills/effects/stunned_effect.nut`

- Changed the Composure entry back to Steelbrow for the Sturdy tree
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`

- Fixed the IsPerformingAttackOfOpportunity index
  - `scripts/skills/perks/perk_crGrandslam.nut`
  - `scripts/skills/effects/cr_sword_jugg_effect.nut`
  - `mod_sellswords/hooks_ptr/skills/perks/perk_ptr_swordmaster_juggernaut.nut`

- Removed all references to a non existing item \legend_helmet_busijun
  - `mod_sellswords/config/chiru_helmets.nut`
  - `mod_sellswords/config/tu_helmets.nut`
  - `scripts/entity/world/settlements/buildings/rogue_armorsmith_oriental_building.nut`

- Changed most versions of vanity\legend_helmet_lion_pelt back to the new v17 top\legend_helmet_ancient_lion_mask
  - `mod_sellswords/config/chiru_helmets.nut`
  - `scripts/entity/world/settlements/buildings/rogue_armorsmith_oriental_building.nut`

- Changed several leftover entities from kuangzhanshishuangfu to twinaxes
  - `scripts/entity/world/settlements/buildings/rogue_weaponsmith_oriental_building.nut`
  - `scripts/entity/tactical/humans/crSellsword.nut`
  - `scripts/entity/tactical/humans/barbarian_kuangzhanshi.nut`
  - `scripts/entity/tactical/humans/barbarian_kuangzhanshi02.nut`

- Changed several leftover entities from kuangzhanshishuangkandao to twincleavers
  - `scripts/entity/world/settlements/buildings/rogue_weaponsmith_oriental_building.nut`
  - `scripts/entity/tactical/humans/crSellsword.nut`
  - `scripts/entity/tactical/humans/barbarian_kuangzhanshi.nut`
  - `scripts/entity/tactical/humans/barbarian_kuangzhanshi02.nut`

- Changed several entities from barbarian_kuangzhanshi to barbarian_dualwielder
  - `scripts/config/a_sellswords_spawn_troops_.nut`
  - `scripts/entity/tactical/humans/barbarian_kuangzhanshi.nut`
  - `scripts/entity/tactical/humans/barbarian_kuangzhanshi02.nut`

- Did a bit of rejigging so that the trait trees are more balanced and thematic
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`


-----------------------------------------------------------------------------------------------------

## 5.4.15

- Removed the duplicate LegendPiercingShot from the Crossbow tree
  - `mod_sellswords/hooks/config/z_perks_tree_weapons.nut`

- Removed the duplicate LegendFreedomOfMovement from the Light Armour tree
  - `mod_sellswords/hooks/config/z_perks_tree_defense.nut`

- Removed the duplicate LegendPacifist and crScintillating from their respective Trait trees
  - `mod_sellswords/hooks/config/z_perks_tree_traits.nut`

- Replaced crScintillating with the new Legend Adaptive Perk
  - `mod_sellswords/hooks_ptr/config/z_perks_tree_traits.nut`

- Deleted all reference to crScintillating as it's now redundant with the new Legends Adaptive perk
  - `gfx/ui/perks/crScintillating.png and crScintillating_bw.png`
  - `mod_sellswords/config/perk_defs.nut`
  - `mod_sellswords/hooks/events/events/dlc4/kings_guard_2_event.nut`
  - `mod_sellswords/hooks/events/events/dlc8/anatomist_helps_blighted_guy_2_event.nut`
  - `mod_sellswords/hooks/events/events/dlc8/disowned_noble_welcomed_back_event.nut`
  - `mod_sellswords/hooks_ptr/skills/backgrounds/legend_lonewolf_background.nut`
  - `scripts/skills/perks/perk_crScintillating.nut`

- Raised the bonus from +5 to +10. Old increase didn't feel like it warranted a perk point for such low and restrictive buffs
  - `scripts/skills/perks/perk_crAnchor.nut`

- `scripts/skills/perks/perk_crGuardian.nut`
- `mod_sellswords/config/perk_defs.nut`

Changed name to pull from the perk_defs.nut and edited the isInEffect() function to correctly pull if shield is used

- Added a new onInit function for the crbolstered_effect to be added which enables the new hooked Guardian perk to work
  - `mod_sellswords/hooks/entity/tactical/actor.nut`


-----------------------------------------------------------------------------------------------------

## 5.4.14

- `mod_sellswords/hooks/hooks_dogs.nut`

Fixed the old b. formats to ::m.BaseProperties.

- `mod_sellswords/hooks/hooks_rune_blueprints.nut`

Deleted as redundant now

- `mod_sellswords/hooks_ptr/skills/perks/perk_ptr_en_garde.nut`
- `mod_sellswords/hooks_ptr/config/string.nut`

Deleted, effect was very convoluted and took away from what direction PTR initially went with for the perk  
Deleted references to PTREnGarde

- `mod_sellswords/config/chiru_helmets.nut`

Changed all outdated versions of helm\legend_helmet_ancient_lion_mask to legend_helmets\vanity\legend_helmet_lion_pelt

- `scripts/entity/tactical/humans/crHonoraryknight.nut`
- `scripts/entity/tactical/humans/crGuardsman.nut`

Added if (::Is_PTR_Exist) to the \perk_str_line_breaker entries on tactical entities

- `mod_sellswords/hooks/items/legend_armor/cloth/legend_tunic_noble.nut`

Changed Noble Tunic hook to 0 stam 30 durability, a pricy alternative to the southern light armour

- `mod_sellswords/hooks/entity/world/settlements/buildings/armorsmith_building.nut`

Added a hook for the Armorsmith building to allow for the new Wander's Coat and Knightly Robe items to spawn


-----------------------------------------------------------------------------------------------------

## 5.4.13

- `mod_sellswords/config/chiru_helmets.nut`
- `scripts/entity/world/settlements/buildings/rogue_armorsmith_oriental_building.nut`

Changed all outdated versions of legend_helmets\helm\legend_helmet_lion_helm to legend_helmets\vanity\legend_helmet_lion_pelt

- `mod_sellswords/hooks_ptr/skills/perks/perk_ptr_eyes_up.nut`

Fixed the bugged interactions by cleaning up the hooks that affected the perk


-----------------------------------------------------------------------------------------------------

## 5.4.12

- `scripts/entity/tactical/humans/crOutlander.nut`
- `mod_sellswords/hooks/entity/world/settlements/buildings/alchemist_building.nut`
- `scripts/entity/world/settlements/buildings/rogue_alchemist_building.nut`

Changed references from huomao to advancedfirelance

- `mod_sellswords/hooks_ptr/skills/effects/ptr_bolstered_effect.nut`
- `scripts/skills/perks/perk_crGuardian.nut` (new)

Deleted the hook in ptr_bolstered_effect which only existed for crGuardian  
Added new skill effect for it instead so it wasn't PTR dependant
