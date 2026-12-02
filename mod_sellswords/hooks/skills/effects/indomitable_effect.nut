::Mod_Sellswords.HooksMod.hook("scripts/skills/effects/indomitable_effect", function ( q ) {

	q.m.Islow <- false;
	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		local smc = this.m.Islow ? 0.5 : 1;

		foreach( line in ret )
		{
			if (("icon" in line) && line.icon == "ui/icons/damage_received.png")
				line.text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.indomitable_effect.Tooltip1, 100 - 50 * smc);
		}

		ret.push({
			id = 10,
			type = "text",
			icon = "ui/icons/bravery.png",
			text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.indomitable_effect.Tooltip2, 100 * smc)
		});
		return ret;
	}

	q.onUpdate = @(__original) function( _properties )
	{
		local smc = 1;
		if (this.m.Islow)
		{
			smc = 0.5;
		}
		_properties.DamageReceivedTotalMult *= (1 - 0.5 * smc);
		_properties.IsImmuneToStun = true;
		_properties.IsImmuneToKnockBackAndGrab = true;
		_properties.AggroMult *= 0.5;
		_properties.Bravery += this.getContainer().getActor().getBaseProperties().getBravery() * smc;
	};
});
