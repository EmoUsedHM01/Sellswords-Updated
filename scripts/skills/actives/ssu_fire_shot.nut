this.ssu_fire_shot <- this.inherit("scripts/skills/skill", {
	m = {
		AdditionalAccuracy = 0,
		AdditionalHitChance = 0,
		IsAimed = false,
		FiringGun = null
	},
	function onItemSet()
	{
		this.m.MaxRange = this.m.Item.getRangeMax();
		this.m.DirectDamageMult = this.m.Item.m.DirectDamageMult;
	}

	function create()
	{
		this.m.ID = "actives.ssu_fire_shot";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_fire_shot.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_fire_shot.Description;
		this.m.KilledString = "Shot";
		this.m.Icon = "skills/active_203.png";
		this.m.IconDisabled = "skills/active_203_sw.png";
		this.m.Overlay = "active_203";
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
		this.m.ActionPointCost = 3;
		this.m.FatigueCost = 3;
		this.m.MinRange = 1;
		this.m.MaxRange = 7;
		this.m.MaxLevelDifference = 10;
	}

	function isAimed()
	{
		return this.m.IsAimed || ::Mod_Sellswords.Firearms.hasTakeAim(this.getContainer().getActor());
	}

	// matchlocks loaded with a powder bag use Line Them Up instead
	function isAvailable()
	{
		return !::Mod_Sellswords.Firearms.isMatchlock(this.getItem()) || !::Mod_Sellswords.Firearms.usesPowder(this.getContainer().getActor());
	}

	// reports no range while the ammo rules this attack out, so the AI does not position for it
	function getMaxRange()
	{
		return this.getContainer() == null || this.isAvailable() ? this.m.MaxRange : 0;
	}

	function getTooltip()
	{
		local actor = this.getContainer().getActor();
		local ret = this.getDefaultTooltip();
		local accuracy = 15 + this.m.AdditionalAccuracy;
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
			text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.ssu_firearms.HitChance, accuracy >= 0 ? "%positive%" : "%negative%", accuracy >= 0 ? "+" + accuracy : accuracy, -3 + this.m.AdditionalHitChance)
		});

		if (::Mod_Sellswords.Firearms.isLoadedByShot(this.getItem()))
		{
			local shots = 0;

			foreach (gun in this.getLoadedGuns())
				shots += gun.getAmmo();

			ret.push({
				id = 8,
				type = "text",
				icon = "ui/icons/ammo.png",
				text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.ssu_firearms.PistolsLeft, shots)
			});

			if (this.getLoadedGuns().len() > 1)
			{
				ret.push({
					id = 9,
					type = "text",
					icon = "ui/icons/special.png",
					text = ::Mod_Sellswords.Strings.ssu_fire_shot.BothPistols
				});
			}
		}
		else
		{
			ret.push(::Mod_Sellswords.Firearms.getAmmoTooltip(8, actor));

			if (!this.getItem().isLoaded())
				ret.push(::Mod_Sellswords.Firearms.getReloadTooltip(9));
		}

		if (::Mod_Sellswords.Firearms.hasTakeAim(actor))
			ret.push(::Mod_Sellswords.Firearms.getTakeAimTooltip(10, ::Mod_Sellswords.Strings.ssu_fire_shot.TakeAim));

		if (this.getContainer().hasPerk(::Legends.Perk.LegendBarrage))
			ret.push(::Mod_Sellswords.Firearms.getBarrageTooltip(11));

		return ret;
	}

	// read by the handgonne AI when it picks a target
	function getAffectedTiles( _targetTile )
	{
		return [
			_targetTile
		];
	}

	function getLoadedGuns()
	{
		local item = this.getItem();
		local guns = ::Mod_Sellswords.Firearms.isPistol(item) ? ::Mod_Sellswords.Firearms.getPistols(this.getContainer().getActor()) : [item];
		return guns.filter(@(_idx, _gun) _gun.isLoaded());
	}

	function getPreviewGun()
	{
		local guns = this.getLoadedGuns();
		return guns.len() != 0 ? guns[0] : this.getItem();
	}

	function isUsable()
	{
		return this.skill.isUsable() && this.getLoadedGuns().len() != 0 && this.isAvailable();
	}

	function onUpdate( _properties )
	{
		this.m.IsHidden = !this.isAvailable();
	}

	function onAfterUpdate( _properties )
	{
		this.m.FatigueCostMult = ::Mod_Sellswords.Firearms.isSpecialized(_properties) ? this.Const.Combat.WeaponSpecFatigueMult : 1.0;
		this.m.AdditionalAccuracy = this.m.Item.getAdditionalAccuracy();
		this.m.MaxRange = this.m.Item.getRangeMax() + (::Mod_Sellswords.Firearms.isSpecialized(_properties) ? 1 : 0);
	}

	function onUse( _user, _targetTile )
	{
		local aimed = ::Mod_Sellswords.Firearms.hasTakeAim(_user);
		this.m.IsAimed = aimed;
		local target = _targetTile.getEntity();
		local hits = ::Mod_Sellswords.Firearms.getHits(_user);
		local ret = false;

		foreach (gun in this.getLoadedGuns())
		{
			this.m.FiringGun = gun;

			for (local i = 0; i < hits; ++i)
			{
				if (!::Legends.S.isEntityNullOrDead(target, _user))
					ret = this.attackEntity(_user, target, !aimed) || ret;
			}

			if (::Mod_Sellswords.Firearms.isLoadedByShot(gun))
				gun.consumeAmmo();
			else
				gun.setLoaded(false);
		}

		this.m.FiringGun = null;
		this.m.IsAimed = false;

		if (aimed)
			::Mod_Sellswords.Firearms.consumeTakeAim(_user);

		return ret;
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_skill != this)
			return;

		_properties.RangedSkill += 15 + this.m.AdditionalAccuracy;
		::Mod_Sellswords.Firearms.applyOffhandDamage(_properties, this.getContainer().getActor(), this.m.FiringGun != null ? this.m.FiringGun : this.getPreviewGun());

		if (!this.isAimed())
		{
			_properties.HitChanceAdditionalWithEachTile += -3 + this.m.AdditionalHitChance;
			return;
		}

		_properties.RangedAttackBlockedChanceMult = 0.0;

		if (_properties.HitChanceAdditionalWithEachTile < 0)
			_properties.HitChanceAdditionalWithEachTile = 0;
	}

});
