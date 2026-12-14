::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/lunge_skill", function ( q ) {

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		if (::Legends.Perks.has(this.getContainer(), ::Legends.Perk.LegendFreedomOfMovement))
			this.m.FatigueCostMult *= 2.0;
	}

});
