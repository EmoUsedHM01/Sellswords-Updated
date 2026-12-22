::SSU.HooksMod.hook("scripts/skills/perks/perk_overwhelm", function ( q ) {

	q.onAdded <- function ()
	{
		if (!::Legends.Actives.has(this, ::Legends.Active.SsuOverwhelmAttack) && this.getContainer().getActor().isPlayerControlled())
			::Legends.Actives.grant(this, ::Legends.Active.SsuOverwhelmAttack);
	}

	q.onRemoved <- function ()
	{
		::Legends.Actives.remove(this, ::Legends.Active.SsuOverwhelmAttack);
	}

});