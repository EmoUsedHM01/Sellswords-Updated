this.ssu_fire_shell <- this.inherit("scripts/skills/skill", {
	m = {
		Prepared = false,
		IsAimed = false,
		AffectedTiles = []
	},
	function create()
	{
		this.m.ID = "actives.ssu_fire_shell";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_fire_shell.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_fire_shell.Description;
		this.m.KilledString = "Blown to bits";
		this.m.Icon = "skills/ssu_fire_shell.png";
		this.m.IconDisabled = "skills/ssu_fire_shell_sw.png";
		this.m.Overlay = "ssu_fire_shell";
		this.m.SoundOnUse = [
			"sounds/combat/dlc6/fire_mortar_01.wav",
			"sounds/combat/dlc6/fire_mortar_02.wav",
			"sounds/combat/dlc6/fire_mortar_03.wav",
			"sounds/combat/dlc6/fire_mortar_04.wav"
		];
		this.m.SoundOnHit = [
			"sounds/combat/dlc6/fire_mortar_impact_01.wav"
		];
		this.m.SoundOnHitDelay = 0;
		this.m.Type = this.Const.SkillType.Active;
		this.m.Order = this.Const.SkillOrder.OffensiveTargeted;
		this.m.Delay = 750;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsTargetingActor = false;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.IsRanged = true;
		this.m.IsIgnoredAsAOO = true;
		this.m.IsShowingProjectile = false;
		this.m.IsWeaponSkill = true;
		this.m.IsUsingHitchance = false;
		this.m.IsDoingForwardMove = false;
		this.m.IsVisibleTileNeeded = false;
		this.m.IsAOE = true;
		this.m.InjuriesOnBody = this.Const.Injury.BurningAndPiercingBody;
		this.m.InjuriesOnHead = this.Const.Injury.BurningAndPiercingHead;
		this.m.DirectDamageMult = 0.25;
		this.m.ActionPointCost = 6;
		this.m.FatigueCost = 20;
		this.m.MinRange = 3;
		this.m.MaxRange = 8;
		this.m.MaxLevelDifference = 4;
	}

	// handgonnes fire shells only while a bag of shot is equipped
	function isAvailable()
	{
		return ::Mod_Sellswords.Firearms.usesShot(this.getContainer().getActor());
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
		ret.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Mod_Sellswords.Strings.ssu_fire_shell.Tooltip1
		});
		ret.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Mod_Sellswords.Firearms.isSpecialized(actor.getCurrentProperties()) ? ::Mod_Sellswords.Strings.ssu_fire_shell.Tooltip3 : ::Mod_Sellswords.Strings.ssu_fire_shell.Tooltip2
		});
		ret.push(::Mod_Sellswords.Firearms.getAmmoTooltip(8, actor));

		if (!this.getItem().isLoaded())
			ret.push(::Mod_Sellswords.Firearms.getReloadTooltip(9));

		if (::Mod_Sellswords.Firearms.hasTakeAim(actor))
			ret.push(::Mod_Sellswords.Firearms.getTakeAimTooltip(10, ::Mod_Sellswords.Strings.ssu_fire_shell.TakeAim));

		return ret;
	}

	function isUsable()
	{
		return this.skill.isUsable() && !this.m.Prepared && this.getItem().isLoaded() && this.isAvailable();
	}

	function getAffectedTiles( _targetTile )
	{
		local ret = [
			_targetTile
		];

		if (::Mod_Sellswords.Firearms.hasTakeAim(this.getContainer().getActor()))
			return ret;

		for (local i = 0; i < 6; ++i)
		{
			if (_targetTile.hasNextTile(i))
				ret.push(_targetTile.getNextTile(i));
		}

		return ret;
	}

	function onTargetSelected( _targetTile )
	{
		foreach (tile in this.getAffectedTiles(_targetTile))
			this.Tactical.getHighlighter().addOverlayIcon(this.Const.Tactical.Settings.AreaOfEffectIcon, tile, tile.Pos.X, tile.Pos.Y);
	}

	function onAfterUpdate( _properties )
	{
		this.m.FatigueCostMult = ::Mod_Sellswords.Firearms.isSpecialized(_properties) ? this.Const.Combat.WeaponSpecFatigueMult : 1.0;
		// the AI does not back off to make room, so it may lob a shell one tile closer
		this.m.MinRange = this.getContainer().getActor().isPlayerControlled() ? 3 : 2;
		this.m.MaxRange = 8 + (::Mod_Sellswords.Firearms.isSpecialized(_properties) ? 1 : 0);
	}

	// read by the AI, a shell is worth less against someone free to walk out of it
	function getExpectedDamage( _target )
	{
		local ret = this.skill.getExpectedDamage(_target);
		local properties = _target.getCurrentProperties();

		if (properties.IsStunned || properties.IsRooted || _target.getTile().hasZoneOfControlOtherThan(_target.getAlliedFactions()))
			return ret;

		foreach (key, value in ret)
			ret[key] = value * 0.6;

		return ret;
	}

	function onUse( _user, _targetTile )
	{
		this.m.AffectedTiles = this.getAffectedTiles(_targetTile);
		this.m.IsAimed = ::Mod_Sellswords.Firearms.consumeTakeAim(_user);
		this.m.Prepared = true;

		foreach (tile in this.m.AffectedTiles)
		{
			tile.Properties.IsMarkedForImpact = true;
			tile.spawnDetail("mortar_target_02", this.Const.Tactical.DetailFlag.SpecialOverlay, false, true);
		}

		local myTile = _user.getTile();

		if (myTile.IsVisibleForPlayer)
		{
			local particles = _user.isAlliedWithPlayer() ? this.Const.Tactical.MortarFireRightParticles : this.Const.Tactical.MortarFireLeftParticles;

			foreach (effect in particles)
				this.Tactical.spawnParticleEffect(false, effect.Brushes, myTile, effect.Delay, effect.Quantity, effect.LifeTimeQuantity, effect.SpawnRate, effect.Stages, this.createVec(0, 0));
		}

		if (!_user.isHiddenToPlayer())
			this.Tactical.EventLog.log(::Mod_Sellswords.text(::Mod_Sellswords.Strings.ssu_fire_shell.Log1, this.Const.UI.getColorizedEntityName(_user)));

		this.getItem().setLoaded(false);

		if (_user.isPlayerControlled())
		{
			if (::Mod_Sellswords.Firearms.isSpecialized(_user.getCurrentProperties()) && this.Tactical.TurnSequenceBar.canEntityWait(_user))
				this.Tactical.TurnSequenceBar.entityWaitTurn(_user);
			else
				_user.m.IsTurnDone = true;

			this.Tactical.State.updateCurrentEntity();
		}
		else
		{
			_user.setActionPoints(0);
		}

		return true;
	}

	function clearTiles()
	{
		foreach (tile in this.m.AffectedTiles)
		{
			tile.clear(this.Const.Tactical.DetailFlag.SpecialOverlay);
			tile.Properties.IsMarkedForImpact = false;
		}

		this.m.AffectedTiles = [];
		this.m.Prepared = false;
		this.m.IsAimed = false;
	}

	function hitTarget( _user, _target, _damageMult )
	{
		if (::Legends.S.isEntityNullOrDead(_target))
			return;

		local properties = this.getContainer().buildPropertiesForUse(this, _target);
		local damage = this.Math.rand(properties.DamageRegularMin, properties.DamageRegularMax) * properties.DamageRegularMult * properties.DamageTotalMult * properties.RangedDamageMult * _damageMult;
		::Mod_Sellswords.Firearms.shellshock(_target);

		if (::Legends.S.isEntityNullOrDead(_target))
			return;

		local hitInfo = clone this.Const.Tactical.HitInfo;
		hitInfo.DamageRegular = damage;
		hitInfo.DamageArmor = damage * properties.DamageArmorMult;
		hitInfo.DamageDirect = this.Math.minf(1.0, properties.DamageDirectMult * (this.m.DirectDamageMult + properties.DamageDirectAdd));
		hitInfo.BodyPart = this.Const.BodyPart.Body;
		hitInfo.BodyDamageMult = 1.0;
		hitInfo.FatalityChanceMult = 0.0;
		hitInfo.Injuries = this.Const.Injury.BurningAndPiercingBody;
		_target.onDamageReceived(_user, this, hitInfo);
	}

	function onImpact()
	{
		local user = this.getContainer().getActor();
		local tiles = this.m.AffectedTiles;
		local aimed = this.m.IsAimed;
		this.clearTiles();

		if (tiles.len() == 0)
			return;

		local center = tiles[0];
		this.Sound.play(this.m.SoundOnHit[this.Math.rand(0, this.m.SoundOnHit.len() - 1)], 1.0, center.Pos);
		this.Tactical.EventLog.log(::Mod_Sellswords.Strings.ssu_fire_shell.Log2);

		if (center.IsVisibleForPlayer)
		{
			this.Tactical.getCamera().quake(this.createVec(0, -1.0), 6.0, 0.16, 0.35);

			foreach (effect in this.Const.Tactical.MortarImpactParticles)
				this.Tactical.spawnParticleEffect(false, effect.Brushes, center, effect.Delay, effect.Quantity, effect.LifeTimeQuantity, effect.SpawnRate, effect.Stages, this.createVec(0, 0));
		}

		foreach (tile in tiles)
		{
			if (tile.IsOccupiedByActor)
				this.hitTarget(user, tile.getEntity(), aimed ? 2.0 : 1.0);

			if (tile.Type != this.Const.Tactical.TerrainType.ShallowWater && tile.Type != this.Const.Tactical.TerrainType.DeepWater)
			{
				tile.clear(this.Const.Tactical.DetailFlag.Scorchmark);
				tile.spawnDetail("impact_decal", this.Const.Tactical.DetailFlag.Scorchmark, false, true);
			}
		}

		if (!aimed)
			return;

		for (local i = 0; i < 6; ++i)
		{
			if (!center.hasNextTile(i))
				continue;

			local tile = center.getNextTile(i);

			if (tile.IsOccupiedByActor)
				::Mod_Sellswords.Firearms.shellshock(tile.getEntity());
		}
	}

	function onTurnStart()
	{
		if (this.m.Prepared)
			this.onImpact();
	}

	function onResumeTurn()
	{
		local actor = this.getContainer().getActor();

		if (!this.m.Prepared || !::Mod_Sellswords.Firearms.isSpecialized(actor.getCurrentProperties()))
			return;

		this.onImpact();

		if (actor.isPlayerControlled())
		{
			actor.m.IsTurnDone = true;
			this.Tactical.State.updateCurrentEntity();
		}
		else
		{
			actor.setActionPoints(0);
		}
	}

	function onUpdate( _properties )
	{
		this.m.IsHidden = !this.isAvailable();

		if (this.m.Prepared && this.getContainer().getActor().getMoraleState() == this.Const.MoraleState.Fleeing)
			this.clearTiles();
	}

	function onRemoved()
	{
		this.clearTiles();
	}

	function onDeath( _fatalityType )
	{
		this.clearTiles();
	}

	function onCombatFinished()
	{
		this.m.AffectedTiles = [];
		this.m.Prepared = false;
		this.m.IsAimed = false;
	}

});
