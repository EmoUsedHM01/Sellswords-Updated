::SSU.HooksMod.hook("scripts/entity/tactical/enemies/ghost_knight", function ( q ) {

	q.assignRandomEquipment = @(__original) function()
	{
		this.m.Items.equip(this.new("scripts/items/weapons/legendary/ssu_legendary_sword"));
	}

});
