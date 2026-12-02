::Mod_Sellswords.HooksMod.hook("scripts/skills/effects/withered_effect", function ( q ) {

	q.onAdded = @(__original) function()
	{
		local actor = this.getContainer().getActor();

		if (this.getContainer().hasSkill("perk.ssu_rangeddefense") && this.Math.rand(1, 100) <= actor.getBaseProperties().RangedDefense)
		{
			if (!actor.isHiddenToPlayer())
				this.Tactical.EventLog.log(::Mod_Sellswords.text(::Mod_Sellswords.Strings.withered_effect.Log, this.Const.UI.getColorizedEntityName(actor)));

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

		local actor = this.getContainer().getActor();
		_properties.DamageTotalMult *= 1.0 - this.m.TurnsLeft * 0.075;
		_properties.InitiativeMult *= 1.0 - this.m.TurnsLeft * 0.075;
		_properties.StaminaMult *= 1.0 - this.m.TurnsLeft * 0.075;
		_properties.FatigueRecoveryRate -= this.m.TurnsLeft * 3.75;
		_properties.BlockMult *= 1.0 - this.m.TurnsLeft * 0.075;

		if (actor.hasSprite("status_stunned") && !this.getContainer().hasSkill("effects.stunned"))
		{
			actor.getSprite("status_stunned").setBrush("bust_withered");
			actor.getSprite("status_stunned").Visible = true;
			actor.setDirty(true);
		}
	}

});