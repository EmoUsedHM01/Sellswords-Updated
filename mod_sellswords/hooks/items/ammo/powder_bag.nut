::SSU.HooksMod.hook("scripts/items/ammo/powder_bag", function ( q ) {

	q.create = @(__original) function()
	{
		__original();
		this.m.Name = ::SSU.Strings.powder_bag.Name;
		this.m.Description = ::SSU.Strings.powder_bag.Description;
		this.m.Value = 250;
		this.m.Ammo = 10;
		this.m.AmmoMax = 10;
	}

	q.getTooltip = @(__original) function()
	{
		local result = __original();
		result.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.powder_bag.Tooltip1
		});
		return result;
	}

});
