::SSU.HooksMod.hook("scripts/items/item_container", function ( q ) {

	q.canDropItems = @(__original) function ( _killer )
	{
		return __original(::SSU.AllLootDrops ? null : _killer);
	}

	q.onDeserialize = @(__original) function( _in )
	{
		__original(_in);

		foreach (item in this.getAllItems())
		{
			if (!(item.ClassNameHash in ::SSU.LegacyItems.Scripts))
				continue;

			local inBag = item.getCurrentSlotType() == ::Const.ItemSlot.Bag;

			if (inBag)
				this.removeFromBag(item);
			else
				this.unequip(item);

			local replacement = ::SSU.LegacyItems.getReplacement(item);

			if (inBag)
				this.addToBag(replacement);
			else
				this.equip(replacement);
		}
	}

});

::mods_hookNewObject("items/item_container", function ( o ) {

	local canDualWield = o.canDualWield;
	o.canDualWield = function( _actor, _item )
	{
		return ::SSU.Firearms.isPistol(_item) || canDualWield(_actor, _item);
	}

});
