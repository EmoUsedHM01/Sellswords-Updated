::SSU.HooksMod.hook("scripts/skills/actives/legend_grapple_skill", function ( q ) {

	q.create = @(__original) function()
	{
		__original();
		this.m.FatigueCost = 15;
	}
	
});