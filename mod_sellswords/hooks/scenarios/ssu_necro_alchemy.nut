// every bro of an undead origin gets the hidden flag for the Zombie and Skeleton potion crafts
local grant = function( _bro )
{
	if (!_bro.getSkills().hasSkill("special.ssu_necro_alchemy"))
		_bro.getSkills().add(::new("scripts/skills/special/ssu_necro_alchemy"));
};

foreach (scenario in [
	"scripts/scenarios/world/legends_necro_scenario",
	"scripts/scenarios/world/legends_risen_legion_scenario",
	"scripts/scenarios/world/legends_solo_necro_scenario",
	"scripts/scenarios/world/ssu_necro_lorekeeper_scenario"
])
{
	::Mod_Sellswords.HooksMod.hook(scenario, function ( q )
	{
		q.onSpawnAssets = @(__original) function()
		{
			__original();

			foreach (bro in ::World.getPlayerRoster().getAll())
				grant(bro);
		}

		// also runs on load, so older saves get it too
		q.onInit = @(__original) function()
		{
			__original();

			foreach (bro in ::World.getPlayerRoster().getAll())
				grant(bro);
		}

		q.onHiredByScenario = @(__original) function( _bro )
		{
			__original(_bro);
			grant(_bro);
		}
	});
}
