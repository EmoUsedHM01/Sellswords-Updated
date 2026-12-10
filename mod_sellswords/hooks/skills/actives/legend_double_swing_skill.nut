::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/legend_double_swing_skill", function ( q ) {

	// the united Bloodfang Twinblades have their own Swing and no attack in the off hand for this one to use
	q.hasSsuNoSwing <- function()
	{
		local actor = this.getContainer().getActor();
		return ::Mod_Sellswords.DualWield.hasUnitedTwinblades(actor) || ::Mod_Sellswords.Firearms.getPistols(actor).len() != 0;
	}

	q.isHidden = @(__original) function()
	{
		if (__original() || this.getContainer() == null)
			return __original();

		return this.hasSsuNoSwing();
	}

	q.isUsable = @(__original) function()
	{
		return __original() && !this.hasSsuNoSwing();
	}

});
