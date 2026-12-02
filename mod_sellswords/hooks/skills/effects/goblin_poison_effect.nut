::Mod_Sellswords.HooksMod.hook("scripts/skills/effects/goblin_poison_effect", function ( q ) {

	q.onAdded = @(__original) function()
	{
		__original();

		if (this.getContainer().hasSkill("perk.ssu_rangeddefense") && this.Math.rand(1, 100) <= this.getContainer().getActor().getBaseProperties().RangedDefense)
			this.removeSelf();
	}
});