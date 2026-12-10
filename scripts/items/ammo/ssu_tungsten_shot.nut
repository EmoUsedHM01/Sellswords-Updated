this.ssu_tungsten_shot <- this.inherit("scripts/items/ammo/ssu_lead_shot", {
	m = {},
	function create()
	{
		this.ssu_lead_shot.create();
		this.m.Name = ::Mod_Sellswords.Strings.ssu_tungsten_shot.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_tungsten_shot.Description;
		this.m.Icon = "ammo/ssu_tungsten_shot.png";
		this.m.IconEmpty = "ammo/ssu_tungsten_shot_empty.png";
		this.m.Value = 1250;
	}

	function getTooltip()
	{
		local result = this.ssu_lead_shot.getTooltip();

		foreach (i, text in ::Mod_Sellswords.Strings.ssu_tungsten_shot.Tooltips)
		{
			result.push({
				id = 8 + i,
				type = "text",
				icon = "ui/icons/special.png",
				text = text
			});
		}

		return result;
	}

	function onUpdateProperties( _properties )
	{
		this.ammo.onUpdateProperties(_properties);
		if (!::Mod_Sellswords.Firearms.hasFirearm(this.getContainer().getActor()))
			return;

		_properties.RangedDamageMult *= 1.5;
	}

});
