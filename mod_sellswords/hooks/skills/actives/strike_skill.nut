::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/strike_skill", function ( q ) {

	q.m.ApplyBonusToBodyPart <- -1;

	q.getTooltip = @(__original) function()
	{
		local ret = __original();

		if (this.m.ApplyAxeMastery && this.getContainer().hasSkill("perk.ssu_hack_spm"))
		{
			ret.push({
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Mod_Sellswords.Strings.strike_skill.Tooltip3
			});
		}

		return ret;
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		if (this.getContainer().hasSkill("perk.ssu_grandslam"))
			this.m.ActionPointCost += 1;
	}

	q.onUse = @(__original) function( _user, _targetTile )
	{
		if (!this.m.ApplyAxeMastery || !this.getContainer().hasSkill("perk.ssu_hack_spm"))
			return __original(_user, _targetTile);

		this.spawnAttackEffect(_targetTile, this.Const.Tactical.AttackEffectSplitShield);
		local targetEntity = _targetTile.getEntity();
		local success = this.attackEntity(_user, _targetTile.getEntity());

		if (!_user.isAlive() || _user.isDying())
		{
			return success;
		}
		
		if (success && this.m.ApplyBonusToBodyPart == this.Const.BodyPart.Head && !_targetTile.IsEmpty && targetEntity.isAlive())
		{
			local p = this.getContainer().buildPropertiesForUse(this, targetEntity);
			local hitInfo = clone this.Const.Tactical.HitInfo;
			local damageRegular = this.Math.rand(p.DamageRegularMin, p.DamageRegularMax) * p.DamageRegularMult * 0.25 * p.MeleeDamageMult * p.DamageTotalMult;
			local damageArmor = this.Math.rand(p.DamageRegularMin, p.DamageRegularMax) * p.DamageArmorMult * 0.25;
			local damageDirect = this.Math.minf(1.0, p.DamageDirectMult * (this.m.DirectDamageMult + p.DamageDirectAdd + p.DamageDirectMeleeAdd));
			hitInfo.DamageRegular = damageRegular;
			hitInfo.DamageArmor = damageArmor;
			hitInfo.DamageDirect = damageDirect;
			hitInfo.BodyPart = this.m.ApplyBonusToBodyPart;
			hitInfo.BodyDamageMult = 1.0;
			targetEntity.onDamageReceived(this.getContainer().getActor(), this, hitInfo);
			this.m.ApplyBonusToBodyPart = -1;
		}

		return success;
	}

	q.onTargetHit <- function( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		if (_skill == this)
		{
			this.m.ApplyBonusToBodyPart = _bodyPart == this.Const.BodyPart.Body ? this.Const.BodyPart.Head : this.Const.BodyPart.Body;
		}
	}

});
