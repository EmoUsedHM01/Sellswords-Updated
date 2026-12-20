::SSU.HooksMod.hook("scripts/skills/traits/oath_of_fortification_trait", function( q ) {
	
	q.getTooltip = @(__original) function()
	{
		local ret = __original();

		foreach (tooltip in ret)
		{
			if (tooltip.id == 12) continue;

			tooltip.text = ::SSU.Strings.oath_of_fortification_trait.Tooltip;
			break;
		}

		return ret;
	}
});
