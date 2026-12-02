::Mod_Sellswords.HooksMod.hook("scripts/items/weapons/barbarians/skull_hammer", function ( q ) {
	
	q.create = @(__original) function()
	{
		__original();

		this.m.Variants.push(3);
		this.setVariant(this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)]);
	}
	
});
