this.ssu_afarit_stone_skill <- this.inherit("scripts/skills/actives/sling_stone_skill", {
	m = {},
	function create()
	{
		this.sling_stone_skill.create();
		this.m.ID = "actives.ssu_afarit_stone";
		this.m.Description = ::SSU.Strings.ssu_afarit_stone_skill.Description;
	}

	function getTooltip()
	{
		local ret = this.sling_stone_skill.getTooltip();
		ret.push({
			id = 10,
			type = "text",
			icon = "ui/icons/hitchance.png",
			text = ::SSU.Strings.ssu_afarit_stone_skill.Tooltip1
		});
		ret.push({
			id = 11,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.ssu_afarit_stone_skill.Tooltip2
		});
		return ret;
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		this.sling_stone_skill.onAnySkillUsed(_skill, _targetEntity, _properties);

		if (_skill == this)
		{
			_properties.HitChanceAdditionalWithEachTile = 0;
			_properties.HitChanceWithEachTileMult = 0.0;
			_properties.RangedAttackBlockedChanceMult = 0.0;
		}
	}

	function onUse( _user, _targetTile )
	{
		if (!_user.isHiddenToPlayer() || _targetTile.IsVisibleForPlayer)
		{
			this.getContainer().setBusy(true);
			local tag = {
				Skill = this,
				User = _user,
				TargetTile = _targetTile
			};
			this.Time.scheduleEvent(this.TimeUnit.Virtual, this.m.Delay, this.onPerformAttack, tag);

			if (!_user.isPlayerControlled() && _targetTile.getEntity().isPlayerControlled())
				_user.getTile().addVisibilityForFaction(this.Const.Faction.Player);

			return true;
		}

		local success = this.attackEntity(_user, _targetTile.getEntity());
		this.summonIfrit(_user, _targetTile, success);
		return success;
	}

	function onPerformAttack( _tag )
	{
		_tag.Skill.getContainer().setBusy(false);
		local success = _tag.Skill.attackEntity(_tag.User, _tag.TargetTile.getEntity());
		_tag.Skill.summonIfrit(_tag.User, _tag.TargetTile, success);
		return success;
	}

	function getEmptyTiles( _tile, _radius )
	{
		local ret = [];
		local seen = {};
		local current = [_tile];
		seen[_tile.ID] <- true;

		for (local r = 0; r < _radius; ++r)
		{
			local next = [];

			foreach (tile in current)
			{
				for (local i = 0; i < this.Const.Direction.COUNT; ++i)
				{
					if (!tile.hasNextTile(i))
						continue;

					local nextTile = tile.getNextTile(i);

					if (nextTile.ID in seen)
						continue;

					seen[nextTile.ID] <- true;
					next.push(nextTile);

					if (nextTile.IsEmpty)
						ret.push(nextTile);
				}
			}

			current = next;
		}

		return ret;
	}

	function summonIfrit( _user, _targetTile, _isHit )
	{
		local tiles = _isHit ? this.getEmptyTiles(_targetTile, 1) : [];

		if (tiles.len() == 0)
			tiles = this.getEmptyTiles(_targetTile, 2);

		if (tiles.len() == 0)
			return;

		local tile = tiles[this.Math.rand(0, tiles.len() - 1)];
		local ifrit = this.Tactical.spawnEntity("scripts/entity/tactical/enemies/ssu_afarit_ifrit", tile.Coords.X, tile.Coords.Y);
		ifrit.setFaction(_user.getFaction() == this.Const.Faction.Player ? this.Const.Faction.PlayerAnimals : _user.getFaction());

		if (tile.IsVisibleForPlayer)
			this.Tactical.EventLog.log(::SSU.text(::SSU.Strings.ssu_afarit_stone_skill.Log, this.Const.UI.getColorizedEntityName(ifrit)));
	}

});
