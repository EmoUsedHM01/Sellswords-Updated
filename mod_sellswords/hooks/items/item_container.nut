::Mod_Sellswords.HooksMod.hook("scripts/items/item_container", function ( q ) {

	q.canDropItems = @(__original) function ( _killer )
	{
		return __original(::Mod_Sellswords.AllLootDrops ? null : _killer);
	}

});

::mods_hookNewObject("items/item_container", function ( o ) {

	local canDualWield = o.canDualWield;
	o.canDualWield = function( _actor, _item )
	{
		return ::Mod_Sellswords.Firearms.isPistol(_item) || canDualWield(_actor, _item);
	}

});
