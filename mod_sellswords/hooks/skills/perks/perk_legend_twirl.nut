::Mod_Sellswords.HooksMod.hook("scripts/skills/perks/perk_legend_twirl", function ( q ) {

	q.onAdded <- function()
	{
		::Legends.Actives.grant(this, ::Legends.Active.Rotation);
	}

	q.onRemoved <- function()
	{
		::Legends.Actives.remove(this, ::Legends.Active.Rotation)
	}

});