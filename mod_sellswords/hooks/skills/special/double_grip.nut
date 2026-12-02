::Mod_Sellswords.HooksMod.hook("scripts/skills/special/double_grip", function ( q ) {

	q.getTooltip = @(__original) function ()
	{
		local cof = 0;
		if (::Legends.Perks.has(this, ::Legends.Perk.SsuGrandslam)) {
			cof += 25;
		}

		local ret = __original();
		if (cof > 0) {
			ret.push({
				id = 11,
				type = "text",
				icon = "ui/icons/regular_damage.png",
				text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.double_grip.Tooltip, cof)
			});
		}
		return ret;
	};

	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		if (this.canDoubleGrip() && ::Legends.Perks.has(this, ::Legends.Perk.SsuGrandslam))
			_properties.MeleeDamageMult *= 1.25;
	}
});
