::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/rotation", function ( q ) {

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		local frkz = this.getContainer().hasSkill("perk.ssu_furinkazan");

		if (frkz && !_properties.IsFleetfooted)
			this.m.FatigueCostMult *= 0.5;

		if ((frkz || this.getContainer().hasSkill("effects.ssu_goblin_sequence")) && !this.getContainer().hasSkill("effects.goblin_grunt_potion"))
			this.m.ActionPointCost -= 1;
	}
});
