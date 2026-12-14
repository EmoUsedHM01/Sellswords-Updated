::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/chop", function ( q ) {
	q.m.infantry <- false;
	q.m.IsOrcWeapon <- false;

	q.getTooltip = @( __original ) function()
	{
		local ret = __original();

		foreach (i, tooltip in ret)
		{
			if (tooltip.id != 6) continue;

			local cd = 50;

			if (!this.m.IsHack && this.getContainer().hasSkill("perk.ssu_hack_spm"))
			{
				cd += 50;
			}

			if (this.m.infantry)
			{
				tooltip.text = ::Mod_Sellswords.Strings.chop.Tooltip1;
			}
			else
			{
				tooltip.text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.chop.Tooltip2, cd);
			}

			break;
		}

		if (this.m.IsHack && this.getContainer().hasSkill("perk.ssu_hack_spm"))
		{
			ret.push({
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Mod_Sellswords.Strings.chop.Tooltip3
			});
		}

		return ret;
	}

	q.onUse = @( __original ) function( _user, _targetTile )
	{
		if (!this.m.IsHack || !this.getContainer().hasSkill("perk.ssu_hack_spm"))
			return __original(_user, _targetTile);

		local target = _targetTile.getEntity();
		local success = __original(_user, _targetTile);

		if (!_user.isAlive() || _user.isDying() || target == null || !target.isAlive() || target.isDying() || !target.isPlacedOnMap() || _targetTile.getEntity() != target)
			return success;

		return __original(_user, _targetTile) || success;
	}

	q.isHidden = @( __original ) function()
	{
		local shield = 1;
		if (this.getContainer().hasSkill("actives.shieldwall"))
		{
			shield = 0;
		}
		return this.m.IsOrcWeapon == true && shield == 0;
	}

	q.onAnySkillUsed = @( __original ) function( _skill, _targetEntity, _properties )
	{
		__original(_skill, _targetEntity, _properties);

		if (_skill == this)
		{
			if (this.getContainer().hasSkill("perk.ssu_hack_spm"))
			{
				if (this.m.IsHack)
					_properties.DamageTotalMult *= 0.8;
				else
					_properties.DamageAgainstMult[this.Const.BodyPart.Head] += 0.5;
			}
			
			if (this.m.infantry)
			{			
				_properties.HitChanceMult[this.Const.BodyPart.Head] = 0.0;
				_properties.HitChanceMult[this.Const.BodyPart.Body] = 1.0;
			}
		}
	}
});
