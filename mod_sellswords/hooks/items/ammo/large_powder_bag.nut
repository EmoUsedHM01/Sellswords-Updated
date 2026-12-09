::Mod_Sellswords.HooksMod.hook("scripts/items/ammo/large_powder_bag", function ( q ) {

	q.create = @(__original) function()
	{
		__original();
		this.m.Name = ::Mod_Sellswords.Strings.large_powder_bag.Name;
		this.m.Description = ::Mod_Sellswords.Strings.large_powder_bag.Description;
		this.m.Value = 1250;
		this.m.Ammo = 10;
		this.m.AmmoMax = 10;
	}

	q.getTooltip = @(__original) function()
	{
		local result = __original();

		foreach (i, text in ::Mod_Sellswords.Strings.large_powder_bag.Tooltips)
		{
			result.push({
				id = 7 + i,
				type = "text",
				icon = "ui/icons/special.png",
				text = text
			});
		}

		return result;
	}

	// every firearm skill hits twice, see ::Mod_Sellswords.Firearms.getHits
	q.onUpdateProperties = @(__original) function( _properties )
	{
		__original(_properties);
		local item = this.getContainer().getActor().getItems().getItemAtSlot(::Const.ItemSlot.Mainhand);

		if (::Mod_Sellswords.Firearms.isFirearm(item))
			_properties.RangedDamageMult *= 0.75;
	}

});
