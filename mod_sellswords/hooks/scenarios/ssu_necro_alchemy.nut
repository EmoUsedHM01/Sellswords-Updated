// every bro of an undead origin gets the hidden flag for the Zombie and Skeleton potion crafts
local grant = function( _bro )
{
	if (!::Legends.Effects.has(_bro, ::Legends.Effect.SsuNecroAlchemy))
		::Legends.Effects.grant(_bro, ::Legends.Effect.SsuNecroAlchemy);
};

foreach (scenario in [
	"scripts/scenarios/world/legends_necro_scenario",
	"scripts/scenarios/world/legends_risen_legion_scenario",
	"scripts/scenarios/world/legends_necromancer_scenario",
	"scripts/scenarios/world/ssu_necro_lorekeeper_scenario"
])
{
	::SSU.HooksMod.hook(scenario, function ( q )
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
