::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/split_man", function ( q ) {

	q.m.crcriticalbonus <- 0.5;
	q.m.infantry <- 0;

	q.resetcrcriticalbonus <- function()
	{
		this.m.crcriticalbonus = 0.5;
	}

	q.isHidden = @( __original ) function()
	{
		local shield = 1;
		if (this.getContainer().hasSkill("actives.shieldwall"))
		{
			shield = 0;
		}
		return this.m.IsOrcWeapon == true && shield == 1;
	}	

	q.followUpAttack = @() function( _tag )
	{
		if (_tag.Success && this.m.ApplyBonusToBodyPart != -1 && !_tag.TargetTile.IsEmpty && !::Legends.S.isEntityNullOrDead(_tag.User, _tag.TargetEntity) && this.getContainer() != null)
		{
			this.m.crcriticalbonus = this.getContainer().hasSkill("perk.ssu_hack_spm") ? 1 : 0.5;
			local p = this.getContainer().buildPropertiesForUse(this, _tag.TargetEntity);
			local hitInfo = clone ::Const.Tactical.HitInfo;
			local damageMult = p.MeleeDamageMult * p.DamageTotalMult;
			local damageRegular = ::Math.rand(p.DamageRegularMin, p.DamageRegularMax) * p.DamageRegularMult * this.m.crcriticalbonus;
			local damageArmor = ::Math.rand(p.DamageRegularMin, p.DamageRegularMax) * p.DamageArmorMult * this.m.crcriticalbonus;
			local damageDirect = ::Math.minf(1.0, p.DamageDirectMult * (this.m.DirectDamageMult + p.DamageDirectAdd + p.DamageDirectMeleeAdd));
			hitInfo.DamageRegular = damageRegular * damageMult;
			hitInfo.DamageArmor = damageArmor * damageMult;
			hitInfo.DamageDirect = damageDirect;
			hitInfo.BodyPart = this.m.ApplyBonusToBodyPart;
			hitInfo.BodyDamageMult = 1.0;
			hitInfo.FatalityChanceMult = 1.0;
			_tag.TargetEntity.onDamageReceived(_tag.User, this, hitInfo);
		}

		this.m.ApplyBonusToBodyPart = -1;
	}

	q.onAnySkillUsed = @( __original ) function( _skill, _targetEntity, _properties )
	{
		if (_skill == this)
		{
			__original(_skill, _targetEntity, _properties);
			
			if (this.m.infantry == 1)
			{
				_properties.DamageTotalMult *= 1.2;	
				_properties.HitChanceMult[this.Const.BodyPart.Head] = 0.0;
				_properties.HitChanceMult[this.Const.BodyPart.Body] = 1.0;				
			}					
		}
	}

});
