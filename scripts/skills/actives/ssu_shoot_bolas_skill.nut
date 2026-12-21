this.ssu_shoot_bolas_skill <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "actives.ssu_shoot_bolas";
		this.m.Name = ::SSU.Strings.ssu_shoot_bolas_skill.Name;
		this.m.Description = ::SSU.Strings.ssu_shoot_bolas_skill.Description;
		this.m.KilledString = "Shot";
		this.m.Icon = "skills/active_82.png";
		this.m.IconDisabled = "skills/active_82_sw.png";
		this.m.Overlay = "active_82";
		this.m.SoundOnUse = [
			"sounds/combat/bolt_shot_01.wav",
			"sounds/combat/bolt_shot_02.wav",
			"sounds/combat/bolt_shot_03.wav"
		];
		this.m.SoundOnHit = [
			"sounds/combat/throw_ball_hit_01.wav",
			"sounds/combat/throw_ball_hit_02.wav",
			"sounds/combat/throw_ball_hit_03.wav"
		];
		this.m.SoundOnHitShield = [
			"sounds/combat/shield_hit_arrow_01.wav",
			"sounds/combat/shield_hit_arrow_02.wav",
			"sounds/combat/shield_hit_arrow_03.wav"
		];
		this.m.SoundOnMiss = [
			"sounds/combat/bolt_shot_miss_01.wav",
			"sounds/combat/bolt_shot_miss_02.wav",
			"sounds/combat/bolt_shot_miss_03.wav"
		];
		this.m.Type = this.Const.SkillType.Active;
		this.m.Order = this.Const.SkillOrder.OffensiveTargeted;
		this.m.Delay = 100;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.IsRanged = true;
		this.m.IsIgnoredAsAOO = true;
		this.m.IsShowingProjectile = true;
		this.m.IsWeaponSkill = true;
		this.m.IsDoingForwardMove = false;
		this.m.InjuriesOnBody = this.Const.Injury.BluntAndPiercingBody;
		this.m.InjuriesOnHead = this.Const.Injury.BluntAndPiercingHead;
		this.m.DirectDamageMult = 0.6;
		this.m.ActionPointCost = 3;
		this.m.FatigueCost = 5;
		this.m.MinRange = 1;
		this.m.MaxRange = 7;
		this.m.MaxLevelDifference = 4;
		this.m.HitChanceBonus = 10;
		this.m.ProjectileType = this.Const.ProjectileType.Bola;
		this.m.ProjectileTimeScale = 1.5;
		this.m.IsProjectileRotated = false;
	}

	function onItemSet()
	{
		this.m.MaxRange = this.m.Item.getRangeMax();
	}

	function getTooltip()
	{
		local ret = this.getDefaultTooltip();
		ret.push({
			id = 5,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.ssu_shoot_bolas_skill.Tooltip1
		});
		ret.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.ssu_shoot_bolas_skill.Tooltip2
		});
		local ammo = this.getItem().getTotalAmmo();

		if (ammo > 0)
		{
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/icons/ammo.png",
				text = ::SSU.text(::SSU.Strings.ssu_shoot_bolas_skill.Ammo, ammo)
			});
		}
		else
		{
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::SSU.Strings.ssu_shoot_bolas_skill.NoAmmo
			});
		}

		if (!this.getItem().isLoaded())
		{
			ret.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::SSU.Strings.ssu_legendary_crossbow.NotLoaded
			});
		}

		return ret;
	}

	function isUsable()
	{
		return this.skill.isUsable() && this.getItem().isLoaded() && this.getItem().getTotalAmmo() > 0;
	}

	function onAfterUpdate( _properties )
	{
		this.m.FatigueCostMult = _properties.IsSpecializedInCrossbows ? this.Const.Combat.WeaponSpecFatigueMult : 1.0;
		this.m.DirectDamageMult = _properties.IsSpecializedInCrossbows ? 0.7 : 0.6;
	}

	function onUse( _user, _targetTile )
	{
		local success = this.attackEntity(_user, _targetTile.getEntity());
		this.getItem().consumeBola();
		this.getItem().setLoaded(false);
		return success;
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_skill == this)
		{
			_properties.RangedSkill += this.addHitChanceBonus(this.m.Item.getAdditionalAccuracy());
			_properties.HitChanceAdditionalWithEachTile -= 3;
		}
	}

	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		if (_skill != this || ::Legends.S.isEntityNullOrDead(_targetEntity))
			return;

		if (_bodyPart == this.Const.BodyPart.Body)
			::Legends.Effects.grant(_targetEntity, ::Legends.Effect.LegendConstrained);

		if (_targetEntity.getCurrentProperties().IsImmuneToPoison || _damageInflictedHitpoints < this.Const.Combat.PoisonEffectMinDamage || _targetEntity.getFlags().has("undead"))
			return;

		if (!_targetEntity.isHiddenToPlayer())
			this.Tactical.EventLog.log(::SSU.text(::SSU.Strings.ssu_shoot_bolas_skill.Log, this.Const.UI.getColorizedEntityName(_targetEntity)));

		this.spawnIcon("status_effect_54", _targetEntity.getTile());
		local poison = ::Legends.Effects.get(_targetEntity, ::Legends.Effect.GoblinPoison);

		if (poison == null)
			::Legends.Effects.grant(_targetEntity, ::Legends.Effect.GoblinPoison);
		else
			poison.resetTime();
	}

});
