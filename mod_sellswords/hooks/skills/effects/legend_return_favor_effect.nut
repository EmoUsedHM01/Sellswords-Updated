::Mod_Sellswords.HooksMod.hook("scripts/skills/effects/legend_return_favor_effect", function ( q ) {

	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		foreach (entry in ret)
		{
			if (entry.id == 6)
				entry.text = ::Mod_Sellswords.Strings.legend_return_favor_effect.Tooltip1;
			else if (entry.id == 7)
			{
				entry.text = ::Mod_Sellswords.Strings.legend_return_favor_effect.Tooltip2;
				if ("param" in entry) delete entry.param;
			}
		}
		return ret;
	}

	q.getActorHoverTooltip = @() function( _activeEntity, _stacks = 1 )
	{
		return ::Mod_Sellswords.Strings.legend_return_favor_effect.Hover;
	}

	q.onMissed = @(__original) function( _attacker, _skill )
	{
		if (!_skill.isRanged())
		{
			local actor = this.getContainer().getActor();
			local weapon = actor.getMainhandItem();
			if (weapon != null && !weapon.isItemType(::Const.Items.ItemType.MeleeWeapon) || ::Legends.S.isEntityNullOrDead(_attacker, actor) || ::Tactical.TurnSequenceBar.isActiveEntity(actor))
				return;

			local distance = _attacker.getTile().getDistanceTo(actor.getTile());
			if (distance == 1 || (weapon != null && weapon.getRangeMax() >= distance))
			{
				local r = ::Math.rand(1, 100);

				if (r <= 10 && !_attacker.getCurrentProperties().IsImmuneToStun)
				{
					local effect = ::new("scripts/skills/effects/stunned_effect");
					effect.addTurns(1);
					_attacker.getSkills().add(effect);
					if (!actor.isHiddenToPlayer() && _attacker.getTile().IsVisibleForPlayer)
					{
						::Tactical.EventLog.log(::Mod_Sellswords.text(::Mod_Sellswords.Strings.legend_return_favor_effect.Log1, ::Const.UI.getColorizedEntityName(actor), this.Const.UI.getColorizedEntityName(_attacker)));
					}
				}
				else if (r <= 50 && !_attacker.getCurrentProperties().IsImmuneToStun)
				{
					_attacker.getSkills().add(::new("scripts/skills/effects/dazed_effect"));
					if (!actor.isHiddenToPlayer() && _attacker.getTile().IsVisibleForPlayer)
					{
						::Tactical.EventLog.log(::Mod_Sellswords.text(::Mod_Sellswords.Strings.legend_return_favor_effect.Log2, ::Const.UI.getColorizedEntityName(actor), this.Const.UI.getColorizedEntityName(_attacker)));
					}
				}
				else if (r <= 75)
				{
					_attacker.getSkills().add(::new("scripts/skills/effects/staggered_effect"));
					if (!actor.isHiddenToPlayer() && _attacker.getTile().IsVisibleForPlayer)
					{
						::Tactical.EventLog.log(::Mod_Sellswords.text(::Mod_Sellswords.Strings.legend_return_favor_effect.Log3, ::Const.UI.getColorizedEntityName(actor), this.Const.UI.getColorizedEntityName(_attacker)));
					}
				}
			}
		}
	}
});
