::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/rotation", function ( q ) {

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		if (this.getContainer().hasSkill("effects.ssu_goblin_sequence") && !this.getContainer().hasSkill("effects.goblin_grunt_potion"))
			this.m.ActionPointCost -= 1;
	}
});
