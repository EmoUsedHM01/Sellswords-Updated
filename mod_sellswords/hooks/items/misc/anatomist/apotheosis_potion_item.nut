::Mod_Sellswords.HooksMod.hook("scripts/items/misc/anatomist/apotheosis_potion_item", function ( q ) {

	q.getTooltip = @(__original) function()
	{
		local ret = __original();

		for (local i = ret.len() - 1; i >= 0; --i)
		{
			if (ret[i].id == 11)
				ret.remove(i);
		}

		foreach (i, entry in ret)
		{
			if (entry.id == 65)
			{
				ret.insert(i, {
					id = 11,
					type = "text",
					icon = "ui/icons/special.png",
					text = ::Mod_Sellswords.Strings.apotheosis_potion_item.Tooltip
				});
				break;
			}
		}

		return ret;
	}

	q.onUse = @(__original) function( _actor, _item = null )
	{
		if (::isKindOf(_actor, "player"))
		{
			_actor.fillAttributeLevelUpValues(1, false, true);
			_actor.m.LevelUps += 1;
		}

		return this.anatomist_potion_item.onUse(_actor, _item);
	}

});
