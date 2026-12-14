::mods_hookNewObject("ui/screens/tooltip/tooltip_events", function(o) {

	local general_queryUIElementTooltipData = o.general_queryUIElementTooltipData;
	o.general_queryUIElementTooltipData = function (_entityId, _elementId, _elementOwner )
	{
		if (_elementId == "character-stats.Fatigue" && ::Mod_Sellswords.FatigueRecoveryRework)
		{
			local ret = general_queryUIElementTooltipData(_entityId, _elementId, _elementOwner);
			if (ret == null)
				return ret;

			foreach (entry in ret)
			{
				if (entry.id == 2)
					entry.text = ::Mod_Sellswords.Strings.tooltip_events.FatigueRework;
			}

			local entity = _entityId != null ? ::Tactical.getEntityByID(_entityId) : null;
			if (entity != null && ::isKindOf(entity, "actor"))
			{
				local recovery = ::Math.floor(::Math.max(0, entity.getSsuFatigueRecovery()) * entity.getCurrentProperties().FatigueRecoveryRateMult);
				ret.push({
					id = 6,
					type = "text",
					icon = "ui/icons/fatigue.png",
					text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.tooltip_events.FatigueRecovery, recovery)
				});
			}

			return ret;
		}

		switch(_elementId)
		{
		case "character-screen.left-panel-header-module.Experience":
			return [
				{
					id = 1,
					type = "title",
					text = ::Mod_Sellswords.Strings.tooltip_events.Tooltip1
				},
				{
					id = 2,
					type = "description",
					text = ::Mod_Sellswords.Strings.tooltip_events.Tooltip2
				}
			];

		case "character-screen.left-panel-header-module.Level":
			return [
				{
					id = 1,
					type = "title",
					text = ::Mod_Sellswords.Strings.tooltip_events.Tooltip3
				},
				{
					id = 2,
					type = "description",
					text = ::Mod_Sellswords.Strings.tooltip_events.Tooltip4
				}
			];

		case "character-screen.left-panel-header-module.Reserves":
			local text = ::Mod_Sellswords.Strings.tooltip_events.Tooltip5;
			local entity = _entityId != null ? this.Tactical.getEntityByID(_entityId) : null;

			if (entity != null && entity.isInReserves())
			{
				text = ::Mod_Sellswords.Strings.tooltip_events.Tooltip6;
			}

			return [
				{
					id = 1,
					type = "title",
					text = ::Mod_Sellswords.Strings.tooltip_events.Tooltip7
				},
				{
					id = 2,
					type = "description",
					text = text
				}
			];
		}

		return general_queryUIElementTooltipData(_entityId, _elementId, _elementOwner);
	}

});
