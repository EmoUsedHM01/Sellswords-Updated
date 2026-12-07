::Mod_Sellswords.HooksMod.hook("scripts/skills/perks/perk_nimble", function ( q ) {

	q.getChance = @(__original) function( _actor = null )
	{
		local actor = _actor != null ? _actor : this.getContainer().getActor();
		local weight = actor.getItems().getStaminaModifier([::Const.ItemSlot.Body, ::Const.ItemSlot.Head]) * -1;
		local over = ::Math.max(0, weight - 15);

		if (over >= 5)
			return 1.0;

		return 0.4 + 0.6 * ::Math.pow(over / 5.0, 1.5);
	}
});
