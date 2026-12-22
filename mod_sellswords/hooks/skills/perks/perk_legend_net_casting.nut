::SSU.HooksMod.hook("scripts/skills/perks/perk_legend_net_casting", function ( q ) {

	q.onAdded <- function ()
	{
		::Legends.Actives.grant(this, ::Legends.Active.SsuThrowNetFree);
	}

	q.onRemoved <- function ()
	{
		::Legends.Actives.remove(this, ::Legends.Active.SsuThrowNetFree);
	}

});
