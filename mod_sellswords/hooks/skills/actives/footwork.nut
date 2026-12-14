::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/footwork", function ( q ) {

	q.onAfterUpdate = @( __original ) function ( _properties )
	{
		local fat = this.getContainer().getActor().getItems().getStaminaModifier([::Const.ItemSlot.Body, ::Const.ItemSlot.Head]) * -1;
		this.m.FatigueCost = ::Math.min(20, 10 + ::Math.max(0, fat - 15));

		// Legends lowers the cost when used to step to a tile, and handles Fleet-footed and the goblin grunt potion
		__original(_properties);

		if (this.getContainer().hasSkill("effects.ssu_goblin_sequence") && !this.getContainer().hasSkill("effects.goblin_grunt_potion"))
			this.m.ActionPointCost = ::Math.min(this.m.ActionPointCost, 2);
	};
});
