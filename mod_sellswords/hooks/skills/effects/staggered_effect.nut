::Mod_Sellswords.HooksMod.hook("scripts/skills/effects/staggered_effect", function ( q ) {

	q.onAdded = @(__original) function()
	{
		local actor = this.getContainer().getActor();

		if (actor.isPlacedOnMap() && (this.getContainer().hasSkill("perk.ssu_initiative") || this.getContainer().hasSkill("perk.ssu_rangeddefense") && this.Math.rand(1, 100) <= actor.getBaseProperties().RangedDefense))
		{
			if (!actor.isHiddenToPlayer())
				this.Tactical.EventLog.log(::Mod_Sellswords.text(::Mod_Sellswords.Strings.staggered_effect.Log, this.Const.UI.getColorizedEntityName(actor)));

			this.removeSelf();
			return;
		}

		__original();
	}

	q.onUpdate = @(__original) function( _properties )
	{
		if (!this.getContainer().hasSkill("perk.hold_out"))
		{
			__original(_properties);
			return;
		}

		_properties.InitiativeMult *= 0.63;
		_properties.BlockMult *= 0.63;
	}		

	q.getTooltip = @(__original) function()
	{
		local ret = __original();

		if (this.getContainer().hasSkill("perk.hold_out"))
		{
			foreach (entry in ret)
			{
				if ("text" in entry)
					entry.text = ::MSU.String.replace(entry.text, "-50%", "-37%");
			}
		}

		return ret;
	}

	q.getActorHoverTooltip = @(__original) function( _activeEntity, _stacks = 1 )
	{
		local ret = __original(_activeEntity, _stacks);
		return this.getContainer().hasSkill("perk.hold_out") ? ::MSU.String.replace(ret, "-50%", "-37%") : ret;
	}
});
