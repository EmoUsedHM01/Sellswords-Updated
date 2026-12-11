this.ssu_rapid_shots <- this.inherit("scripts/skills/skill", {
	m = {
		AdditionalAccuracy = 0,
		AdditionalHitChance = 0,
		IsPiercing = false
	},
	function onItemSet()
	{
		this.m.MaxRange = this.m.Item.getRangeMax();
		this.m.DirectDamageMult = this.m.Item.m.DirectDamageMult;
	}

	function create()
	{
		this.m.ID = "actives.ssu_rapid_shots";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_rapid_shots.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_rapid_shots.Description;
		this.m.KilledString = "Shot";
		this.m.Icon = "skills/ssu_rapid_shots.png";
		this.m.IconDisabled = "skills/ssu_rapid_shots_sw.png";
		this.m.Overlay = "ssu_rapid_shots";
		this.m.SoundOnUse = [
			"sounds/combat/ssu_arquebus_boom.wav"
		];
		this.m.SoundOnHit = [
			"sounds/combat/bolt_shot_hit_01.wav",
			"sounds/combat/bolt_shot_hit_02.wav",
			"sounds/combat/bolt_shot_hit_03.wav"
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
		this.m.Delay = 750;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.IsRanged = true;
		this.m.IsIgnoredAsAOO = true;
		this.m.IsShowingProjectile = false;
		this.m.IsWeaponSkill = true;
		this.m.IsDoingForwardMove = false;
		this.m.InjuriesOnBody = this.Const.Injury.PiercingBody;
		this.m.InjuriesOnHead = this.Const.Injury.PiercingHead;
		this.m.DirectDamageMult = 0.8;
		this.m.ActionPointCost = 5;
		this.m.FatigueCost = 15;
		this.m.MinRange = 1;
		this.m.MaxRange = 5;
		this.m.MaxLevelDifference = 10;
	}

	function getTooltip()
	{
		local ret = this.getDefaultTooltip();
		local accuracy = this.m.AdditionalAccuracy;
		local shots = this.getItem().getAmmo();
		ret.push({
			id = 6,
			type = "text",
			icon = "ui/icons/vision.png",
			text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.ssu_firearms.Range, this.getMaxRange())
		});
		ret.push({
			id = 7,
			type = "text",
			icon = "ui/icons/hitchance.png",
			text = accuracy == 0 ? ::Mod_Sellswords.text(::Mod_Sellswords.Strings.ssu_firearms.HitChancePerTile, -3 + this.m.AdditionalHitChance) : ::Mod_Sellswords.text(::Mod_Sellswords.Strings.ssu_firearms.HitChance, accuracy >= 0 ? "%positive%" : "%negative%", accuracy >= 0 ? "+" + accuracy : accuracy, -3 + this.m.AdditionalHitChance)
		});

		if (shots > 0)
		{
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/icons/ammo.png",
				text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.ssu_rapid_shots.Tooltip1, shots)
			});
		}
		else
		{
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::Mod_Sellswords.Strings.ssu_rapid_shots.Tooltip2
			});
		}

		if (::Mod_Sellswords.Firearms.hasTakeAim(this.getContainer().getActor()))
			ret.push(::Mod_Sellswords.Firearms.getTakeAimTooltip(10, ::Mod_Sellswords.Strings.ssu_rapid_shots.TakeAim));

		if (this.getContainer().hasPerk(::Legends.Perk.LegendBarrage))
			ret.push(::Mod_Sellswords.Firearms.getBarrageTooltip(11));

		return ret;
	}

	function isUsable()
	{
		return this.skill.isUsable() && this.getItem().isLoaded();
	}

	function onAfterUpdate( _properties )
	{
		this.m.FatigueCostMult = ::Mod_Sellswords.Firearms.isSpecialized(_properties) ? this.Const.Combat.WeaponSpecFatigueMult : 1.0;
		this.m.AdditionalAccuracy = this.m.Item.getAdditionalAccuracy();
		this.m.ActionPointCost = (this.Math.max(1, this.m.Item.getAmmo()) * 3 + 1) / 2;
		this.m.MaxRange = this.m.Item.getRangeMax() + (::Mod_Sellswords.Firearms.isSpecialized(_properties) ? 1 : 0);
	}

	function fire( _user, _target, _aimed )
	{
		if (::Legends.S.isEntityNullOrDead(_user) || ::Legends.S.isEntityNullOrDead(_target))
			return false;

		local userTile = _user.getTile();
		local targetTile = _target.getTile();
		local ret = this.attackEntity(_user, _target);

		if (::Mod_Sellswords.Firearms.getHits(_user) > 1 && !::Legends.S.isEntityNullOrDead(_target, _user))
			ret = this.attackEntity(_user, _target) || ret;

		if (!ret || !_aimed || ::Legends.S.isEntityNullOrDead(_user))
			return ret;

		local dir = userTile.getDirectionTo(targetTile);

		if (!targetTile.hasNextTile(dir))
			return ret;

		local behind = targetTile.getNextTile(dir);

		if (!behind.IsOccupiedByActor || !behind.getEntity().isAttackable() || this.Math.abs(behind.Level - userTile.Level) > 1)
			return ret;

		this.m.IsPiercing = true;
		this.attackEntity(_user, behind.getEntity(), false);
		this.m.IsPiercing = false;
		return ret;
	}

	function onUse( _user, _targetTile )
	{
		local item = this.getItem();
		local target = _targetTile.getEntity();
		local shots = item.getAmmo();
		local aimed = ::Mod_Sellswords.Firearms.consumeTakeAim(_user);

		for (local i = 0; i < shots; ++i)
			item.consumeAmmo();

		local ret = this.fire(_user, target, aimed);

		if (shots <= 1)
			return ret;

		if (this.Tactical.TurnSequenceBar.getActiveEntity().getID() == _user.getID() && (!_user.isHiddenToPlayer() || _targetTile.IsVisibleForPlayer))
		{
			this.m.IsDoingAttackMove = false;
			this.getContainer().setBusy(true);

			for (local i = 1; i < shots; ++i)
			{
				this.Time.scheduleEvent(this.TimeUnit.Virtual, 200 * i, function ( _data )
				{
					if (::Legends.S.isEntityNullOrDead(_user))
						return;

					local skill = _data.Skill;

					if (::Legends.S.isNull(skill.getContainer()))
						skill = _user.getSkills().getSkillByID(_data.ID);

					if (skill != null)
						skill.fire(_user, target, aimed);

					if (_data.IsLast)
					{
						if (skill != null)
							skill.m.IsDoingAttackMove = true;

						_user.getSkills().setBusy(false);
					}
				}.bindenv(this), {
					ID = this.getID(),
					Skill = this,
					IsLast = i == shots - 1
				});
			}

			return true;
		}

		for (local i = 1; i < shots; ++i)
			ret = this.fire(_user, target, aimed) || ret;

		return ret;
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_skill != this)
			return;

		_properties.RangedSkill += this.m.AdditionalAccuracy;
		_properties.HitChanceAdditionalWithEachTile += -3 + this.m.AdditionalHitChance;

		if (this.m.IsPiercing)
			_properties.DamageTotalMult *= 0.5;
	}

});
