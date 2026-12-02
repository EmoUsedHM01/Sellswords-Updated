::Mod_Sellswords.HooksMod.hook("scripts/skills/backgrounds/companion_ranged_background", function ( q ) {

	q.onAddEquipment = @(__original) function()
	{
		__original();
		local talents = this.getContainer().getActor().getTalents();
		talents[this.Const.Attributes.RangedDefense] = 2;
		talents[this.Const.Attributes.Initiative] = 2;
	}
});
