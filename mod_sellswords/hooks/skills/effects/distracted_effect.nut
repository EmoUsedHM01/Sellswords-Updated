::Mod_Sellswords.HooksMod.hook("scripts/skills/effects/distracted_effect", function ( q ) {

	q.onAdded = @(__original) function()
	{
		local actor = this.getContainer().getActor();
		local statusResisted = actor.getCurrentProperties().IsResistantToAnyStatuses ? this.Math.rand(1, 100) <= 50 : false;
		statusResisted = statusResisted || actor.getCurrentProperties().IsResistantToPhysicalStatuses ? this.Math.rand(1, 100) <= 33 : false;
		local crrd = this.getContainer().hasSkill("perk.ssu_rangeddefense") ? this.Math.rand(1, 100) <= actor.getBaseProperties().RangedDefense : false;

		if (statusResisted || crrd)
		{
			if (!actor.isHiddenToPlayer())
			{
				this.Tactical.EventLog.log(::Mod_Sellswords.text(::Mod_Sellswords.Strings.distracted_effect.Log, this.Const.UI.getColorizedEntityName(actor)));
			}

			this.removeSelf();
		}
		else
		{
			this.m.TurnsLeft = this.Math.max(1, 1 + actor.getCurrentProperties().NegativeStatusEffectDuration);
		}
	}

	q.onUpdate = @(__original) function( _properties )
	{
		local actor = this.getContainer().getActor();
		if (this.getContainer().hasSkill("perk.hold_out"))
		{
			_properties.DamageTotalMult *= 0.74;
			_properties.InitiativeMult *= 0.74;
			_properties.BlockMult *= 0.74;
		}
		else
		{
			_properties.DamageTotalMult *= 0.65;
			_properties.InitiativeMult *= 0.65;
			_properties.BlockMult *= 0.65;
		}			

		if (actor.hasSprite("status_stunned") && !this.getContainer().hasSkill("effects.stunned") && !this.getContainer().hasSkill("effects.dazed"))
		{
			actor.getSprite("status_stunned").setBrush("bust_distracted");
			actor.getSprite("status_stunned").Visible = true;
			actor.setDirty(true);
		}
	}		

	q.getTooltip = @(__original) function()
	{
		local ret = __original();

		if (this.getContainer().hasSkill("perk.hold_out"))
		{
			foreach (entry in ret)
			{
				if ("text" in entry)
					entry.text = ::MSU.String.replace(entry.text, "-35%", "-26%");
			}
		}

		return ret;
	}

	q.getActorHoverTooltip = @(__original) function( _activeEntity, _stacks = 1 )
	{
		local ret = __original(_activeEntity, _stacks);
		return this.getContainer().hasSkill("perk.hold_out") ? ::MSU.String.replace(ret, "-35%", "-26%") : ret;
	}
});
