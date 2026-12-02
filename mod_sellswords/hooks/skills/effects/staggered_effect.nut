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
});
