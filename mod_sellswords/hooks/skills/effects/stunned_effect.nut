::Mod_Sellswords.HooksMod.hook("scripts/skills/effects/stunned_effect", function ( q ) {

	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		local penalty = this.getContainer().hasSkill("perk.hold_out") ? 37 : 50;

		foreach( line in ret )
		{
			if (!("icon" in line))
				continue;

			if (line.icon == "ui/icons/melee_defense.png")
				line.text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.stunned_effect.Tooltip1, penalty);
			else if (line.icon == "ui/icons/ranged_defense.png")
				line.text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.stunned_effect.Tooltip2, penalty);
		}

		return ret;
	}		
	q.onAdded = @(__original) function()
	{
		local actor = this.getContainer().getActor();
		local immovableObject = ::Legends.Perks.get(this, ::Legends.Perk.LegendImmovableObject);

		// with Steel Brow or Immovable Object the original turns the stun into a daze
		if (!this.getContainer().hasSkill("perk.steel_brow") && (immovableObject == null || !immovableObject.m.isGrantingStunImmunity))
		{
			local shieldwall = this.getContainer().getSkillByID("effects.shieldwall");

			if (shieldwall != null)
			{
				if (actor.getTile().IsVisibleForPlayer)
					this.Tactical.EventLog.logEx(::Mod_Sellswords.text(::Mod_Sellswords.Strings.stunned_effect.Log2, this.Const.UI.getColorizedEntityName(actor), shieldwall.getName()));

				if (!actor.getCurrentProperties().IsImmuneToStun)
					shieldwall.removeSelf();

				this.removeSelf();
				return;
			}

			if (this.getContainer().hasSkill("perk.ssu_rangeddefense") && this.Math.rand(1, 100) <= actor.getBaseProperties().RangedDefense)
			{
				if (!actor.isHiddenToPlayer())
					this.Tactical.EventLog.log(::Mod_Sellswords.text(::Mod_Sellswords.Strings.stunned_effect.Log3, this.Const.UI.getColorizedEntityName(actor)));

				this.removeSelf();
				return;
			}
		}

		__original();

		if (!this.isGarbage())
		{
			this.m.Container.removeByID("effects.legend_vala_currently_chanting");
			this.m.Container.removeByID("effects.legend_vala_in_trance");
		}
	}

	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		if (_properties.IsImmuneToStun)
			return;

		local mult = (this.getContainer().hasSkill("perk.hold_out") ? 0.63 : 0.5) / 0.75;
		_properties.MeleeDefenseMult *= mult;
		_properties.RangedDefenseMult *= mult;
	}		
});
