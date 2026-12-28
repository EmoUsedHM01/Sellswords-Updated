this.ssu_charge <- this.inherit("scripts/skills/skill", {
	m = {
		IsCharging = false,
		Onlyapplystaggered = false
	},
	function create()
	{
		this.m.ID = "actives.ssu_charge";
		this.m.Name = ::SSU.Strings.ssu_charge.Name;
		this.m.Description = ::SSU.Strings.ssu_charge.Description;
		this.m.Icon = "skills/ssu_charge.png";
		this.m.IconDisabled = "skills/ssu_charge_sw.png";
		this.m.Overlay = "ssu_charge";
		this.m.SoundOnUse = [
			"sounds/combat/rage_01.wav",
			"sounds/combat/rage_02.wav"
		];
		this.m.SoundOnHit = [
			"sounds/combat/knockback_hit_01.wav",
			"sounds/combat/knockback_hit_02.wav",
			"sounds/combat/knockback_hit_03.wav"
		];
		this.m.Type = this.Const.SkillType.Active;
		this.m.Order = this.Const.SkillOrder.OtherTargeted;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsTargetingActor = false;
		this.m.IsVisibleTileNeeded = true;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.IsIgnoredAsAOO = true;
		this.m.IsUsingActorPitch = true;
		this.m.ActionPointCost = 4;
		this.m.FatigueCost = 25;
		this.m.MinRange = 1;
		this.m.MaxRange = 2;
		this.m.MaxLevelDifference = 1;
	}

	function getTooltip()
	{
		local p = this.getContainer().getActor().getCurrentProperties();
		return [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 3,
				type = "text",
				text = this.getCostString()
			}
		];
	}

	function isInActiveZoneOfControl( _tile )
	{
		local actor = this.getContainer().getActor();

		if (!_tile.hasZoneOfControlOtherThan(actor.getAlliedFactions()))
			return false;

		for( local i = 0; i != 6; i = ++i )
		{
			if (!_tile.hasNextTile(i))
				continue;

			local tile = _tile.getNextTile(i);

			if (!tile.IsOccupiedByActor)
				continue;

			local entity = tile.getEntity();

			if (!entity.isAlliedWith(actor) && entity.isExertingZoneOfControl() && entity.hasZoneOfControl())
				return true;
		}

		return false;
	}

	function isUsable()
	{
		return this.skill.isUsable() && !this.isInActiveZoneOfControl(this.getContainer().getActor().getTile()) && !this.getContainer().getActor().getCurrentProperties().IsRooted;
	}

	function onVerifyTarget( _originTile, _targetTile )
	{
		if (!_targetTile.IsEmpty)
			return false;

		if (this.Math.abs(_targetTile.Level - _originTile.Level) > this.m.MaxLevelDifference)
			return false;

		local myPos = _originTile.Pos;
		local targetPos = _targetTile.Pos;
		local distance = _originTile.getDistanceTo(_targetTile);
		local Dx = (targetPos.X - myPos.X) / distance;
		local Dy = (targetPos.Y - myPos.Y) / distance;

		for( local i = 0; i < distance; i = ++i )
		{
			local x = myPos.X + Dx * i;
			local y = myPos.Y + Dy * i;
			local tileCoords = this.Tactical.worldToTile(this.createVec(x, y));
			local tile = this.Tactical.getTile(tileCoords);

			if (!tile.IsOccupiedByActor && !tile.IsEmpty)
				return false;

			if (this.isInActiveZoneOfControl(tile))
				return false;

			if (this.Math.abs(tile.Level - _originTile.Level) > 1)
				return false;
		}

		return true;
	}

	function onUse( _user, _targetTile )
	{
		local tag = {
			Skill = this,
			User = _user,
			OldTile = _user.getTile(),
			TargetTile = _targetTile,
			OnRepelled = this.onRepelled
		};

		if (tag.OldTile.IsVisibleForPlayer || _targetTile.IsVisibleForPlayer)
		{
			local myPos = _user.getPos();
			local targetPos = _targetTile.Pos;
			local distance = tag.OldTile.getDistanceTo(_targetTile);
			local Dx = (targetPos.X - myPos.X) / distance;
			local Dy = (targetPos.Y - myPos.Y) / distance;

			for( local i = 0; i < distance; i = ++i )
			{
				local x = myPos.X + Dx * i;
				local y = myPos.Y + Dy * i;
				local tile = this.Tactical.worldToTile(this.createVec(x, y));

				if (this.Tactical.isValidTile(tile.X, tile.Y) && this.Const.Tactical.DustParticles.len() != 0)
					for( local i = 0; i < this.Const.Tactical.DustParticles.len(); i = ++i )
						this.Tactical.spawnParticleEffect(false, this.Const.Tactical.DustParticles[i].Brushes, this.Tactical.getTile(tile), this.Const.Tactical.DustParticles[i].Delay, this.Const.Tactical.DustParticles[i].Quantity * 0.5, this.Const.Tactical.DustParticles[i].LifeTimeQuantity * 0.5, this.Const.Tactical.DustParticles[i].SpawnRate, this.Const.Tactical.DustParticles[i].Stages);
			}
		}

		this.Tactical.getNavigator().teleport(_user, _targetTile, this.onTeleportDone, tag, false, 2.0);
		return true;
	}

	function onRepelled( _tag )
	{
		this.Tactical.getNavigator().teleport(_tag.User, _tag.TargetTile, null, null, false);
	}

	function onTeleportDone( _entity, _tag )
	{
		local myTile = _entity.getTile();
		local potentialVictims = [];
		local betterThanNothing;
		local ZOC = [];
		local dirToTarget = _tag.OldTile.getDirectionTo(myTile);

		for( local i = 0; i != 6; i = ++i )
		{
			if (!myTile.hasNextTile(i))
			{
			}
			else
			{
				local tile = myTile.getNextTile(i);

				if (!tile.IsOccupiedByActor)
				{
				}
				else
				{
					local target = tile.getEntity();

					if (target.isAlliedWith(_entity))
					{
					}
					else
					{
						ZOC.push(target);

						if (betterThanNothing == null)
							betterThanNothing = target;

						if ((target.getSkills().hasSkill("effects.staggered") || target.getSkills().hasSkill("effects.dazed")) && !target.getCurrentProperties().IsImmuneToStun)
							potentialVictims.push(target);
					}
				}
			}
		}

		foreach( target in ZOC )
		{
			if (!target.onMovementInZoneOfControl(_entity, true))
				continue;

			if (target.onAttackOfOpportunity(_entity, true))
			{
				if (_tag.OldTile.IsVisibleForPlayer || myTile.IsVisibleForPlayer)
					this.Tactical.EventLog.log(::SSU.text(::SSU.Strings.ssu_charge.Log1, this.Const.UI.getColorizedEntityName(_entity)));

				if (!_entity.isAlive() || _entity.isDying())
					return;

				local dir = myTile.getDirectionTo(_tag.OldTile);

				if (myTile.hasNextTile(dir))
				{
					local tile = myTile.getNextTile(dir);

					if (tile.IsEmpty && this.Math.abs(tile.Level - myTile.Level) <= 1 && tile.getDistanceTo(target.getTile()) > 1)
					{
						_tag.TargetTile = tile;
						this.Time.scheduleEvent(this.TimeUnit.Virtual, 50, _tag.OnRepelled, _tag);
						return;
					}
				}

				for( local i = 0; i != 6; i = ++i )
				{
					if (!myTile.hasNextTile(i))
					{
					}
					else
					{
						local tile = myTile.getNextTile(i);

						if (tile.IsEmpty && this.Math.abs(tile.Level - myTile.Level) <= 1)
						{
							if (tile.getZoneOfControlCountOtherThan(_entity.getAlliedFactions()) != 0)
							{
							}
							else
							{
								_tag.TargetTile = tile;
								this.Time.scheduleEvent(this.TimeUnit.Virtual, 50, _tag.OnRepelled, _tag);
								return;
							}
						}
					}
				}

				_tag.TargetTile = _tag.OldTile;
				this.Time.scheduleEvent(this.TimeUnit.Virtual, 50, _tag.OnRepelled, _tag);
				return;
			}
		}

		if (potentialVictims.len() == 0 && betterThanNothing != null)
			potentialVictims.push(betterThanNothing);

		if (potentialVictims.len() != 0)
		{
			local victim = potentialVictims[this.Math.rand(0, potentialVictims.len() - 1)];	

			local attack = _entity.getSkills().getAttackOfOpportunity();

			if (attack != null)
			{
				_tag.Skill.m.IsCharging = true;
				attack.useForFree(victim.getTile());
				_tag.Skill.m.IsCharging = false;
			}

			if (!victim.isAlive() || victim.isDying())
			{
				this.Tactical.EventLog.log(::SSU.text(::SSU.Strings.ssu_charge.Log2, this.Const.UI.getColorizedEntityName(_entity), this.Const.UI.getColorizedEntityName(victim)));	
				return;
			}

			if (_tag.Skill.m.SoundOnHit.len() != 0)
				this.Sound.play(_tag.Skill.m.SoundOnHit[this.Math.rand(0, _tag.Skill.m.SoundOnHit.len() - 1)], this.Const.Sound.Volume.Skill, victim.getPos());

			if (!victim.isHiddenToPlayer())
				local layers = this.Const.ShakeCharacterLayers[this.Const.BodyPart.Body];
				this.Tactical.getShaker().shake(victim, myTile, 2);

			if (!victim.getCurrentProperties().IsImmuneToStun && (victim.getSkills().hasSkill("effects.staggered") || victim.getSkills().hasSkill("effects.dazed")))
			{
				victim.getSkills().add(this.new("scripts/skills/effects/stunned_effect"));
				if (_tag.OldTile.IsVisibleForPlayer || myTile.IsVisibleForPlayer)
					this.Tactical.EventLog.log(::SSU.text(::SSU.Strings.ssu_charge.Log3, this.Const.UI.getColorizedEntityName(_entity), this.Const.UI.getColorizedEntityName(victim)));
			}
			else
			{
				victim.getSkills().add(this.new("scripts/skills/effects/staggered_effect"));
				if (_tag.OldTile.IsVisibleForPlayer || myTile.IsVisibleForPlayer)
					this.Tactical.EventLog.log(::SSU.text(::SSU.Strings.ssu_charge.Log4, this.Const.UI.getColorizedEntityName(_entity), this.Const.UI.getColorizedEntityName(victim)));
			}

			return;
		}
		if (_tag.OldTile.IsVisibleForPlayer || myTile.IsVisibleForPlayer)
			this.Tactical.EventLog.log(::SSU.text(::SSU.Strings.ssu_charge.Log5, this.Const.UI.getColorizedEntityName(_entity)));
	}

	function onAfterUpdate( _properties )
	{
		this.m.FatigueCostMult = _properties.IsFleetfooted ? 0.5 : 1.0;

		if (this.getContainer().getActor().getSkills().hasSkill("effects.goblin_grunt_potion"))
			this.m.ActionPointCost = 3;
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (this.m.IsCharging)
			_properties.DamageTotalMult *= this.getContainer().hasSkill("perk.ssu_grandslam") ? 0.75 : 0.5;
	}

	function onAnySkillExecuted( _skill, _targetTile, _targetEntity, _forFree )
	{
		if (this.m.IsCharging)
			this.m.IsCharging = false;
	}

});
