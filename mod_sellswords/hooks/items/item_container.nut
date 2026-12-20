::SSU.HooksMod.hook("scripts/items/item_container", function ( q ) {

	q.canDropItems = @(__original) function ( _killer )
	{
		return __original(::SSU.AllLootDrops ? null : _killer);
	}

});

::mods_hookNewObject("items/item_container", function ( o ) {

	local canDualWield = o.canDualWield;
	o.canDualWield = function( _actor, _item )
	{
		return ::SSU.Firearms.isPistol(_item) || canDualWield(_actor, _item);
	}

});
