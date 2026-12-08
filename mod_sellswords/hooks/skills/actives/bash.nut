::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/bash", function ( q ) {

	q.m.BonusPerNegativeStatusEffect <- 0.33;
	q.m.Effects <- [
		"effects.stunned",
		"effects.staggered",
		"effects.legend_baffled",
		"effects.dazed"
	];

	// the flag is set after create, so the weapon's armor penetration is taken over here
	q.setItem = @(__original) function( _item )
	{
		__original(_item);

		if (this.m.IsStaffBash && _item != null && _item.m.DirectDamageMult > this.m.DirectDamageMult)
			this.m.DirectDamageMult = _item.m.DirectDamageMult;
	}

	q.getTooltip = @(__original) function()
	{
		local ret = __original();

		if (!this.m.IsStaffBash)
			return ret;

		if (this.getContainer().getActor().getCurrentProperties().IsSpecializedInStaves) {
			ret.push({
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Mod_Sellswords.Strings.bash.Tooltip
			});
		}
		return ret;
	}

	q.onAnySkillUsed = @(__original) function(_skill, _targetEntity, _properties)
	{
		if (_skill == this)
		{
			__original(_skill, _targetEntity, _properties);

			if (!this.m.IsStaffBash)
				return;

			if (this.getContainer().getActor().getCurrentProperties().IsSpecializedInStaves)
			{
				if (_targetEntity == null || !_skill.isAttack())
					return;

				local count = _targetEntity.getSkills().getSkillsByFunction((@(_skill) this.m.Effects.find(_skill.getID()) != null).bindenv(this)).len();
				_properties.DamageTotalMult *= 1.0 + (count * this.m.BonusPerNegativeStatusEffect);
			}
		}
	}

});
