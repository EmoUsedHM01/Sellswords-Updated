::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/return_favor", function ( q ) {

	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		foreach (entry in ret)
		{
			if (entry.id == 6)
				entry.text = ::Mod_Sellswords.Strings.legend_return_favor_effect.Tooltip1;
			else if (entry.id == 7)
			{
				entry.text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.legend_return_favor_effect.Tooltip2, ::Mod_Sellswords.getReturnFavorStunChance(this.getContainer().getActor()));
				if ("param" in entry) delete entry.param;
			}
		}
		return ret;
	}
});
