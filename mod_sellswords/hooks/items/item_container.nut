::Mod_Sellswords.HooksMod.hook("scripts/items/item_container", function ( q ) {

	q.canDropItems = @(__original) function ( _killer )
	{
		return __original(::Mod_Sellswords.AllLootDrops ? null : _killer);
	}

	q.canDualWield = @(__original) function( _actor, _item )
	{
		return ::Mod_Sellswords.Firearms.isPistol(_item) || __original(_actor, _item);
	}

});
