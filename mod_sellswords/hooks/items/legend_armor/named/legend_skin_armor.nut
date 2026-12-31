::SSU.HooksMod.hook("scripts/items/legend_armor/named/legend_skin_armor", function ( q ) {

	q.create = @(__original) function()
	{
		__original();

		this.m.ConditionMax = 220;
		this.m.Condition = this.m.ConditionMax;
	}
});
