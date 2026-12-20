::SSU.HooksMod.hook("scripts/skills/backgrounds/legend_druid_background", function ( q ) {
	
	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		ret.push({
			id = 12,
			type = "text",
			icon = "ui/icons/regular_damage.png",
			text = ::SSU.Strings.legend_druid_background.Tooltip
		});
		return ret;
	}
});
