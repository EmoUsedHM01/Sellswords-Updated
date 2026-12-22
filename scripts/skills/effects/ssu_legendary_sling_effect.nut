this.ssu_legendary_sling_effect <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "effects.ssu_legendary_sling";
		this.m.Name = " ";
		this.m.Description = " ";
		this.m.Icon = "";
		this.m.Type = this.Const.SkillType.Special | this.Const.SkillType.StatusEffect;
		this.m.Order = this.Const.SkillOrder.VeryLast;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = true;
	}

	function getTooltip()
	{
		return this.getDefaultTooltip();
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
		local ifrit;

		if (_user.getFaction() == this.Const.Faction.Player)
		{
			ifrit = this.Tactical.spawnEntity("scripts/entity/tactical/enemies/ssu_afarit_ifrit", tile.Coords.X, tile.Coords.Y);
			ifrit.setFaction(this.Const.Faction.PlayerAnimals);
		}
		else
		{
			ifrit = this.Tactical.spawnEntity("scripts/entity/tactical/enemies/sand_golem", tile.Coords.X, tile.Coords.Y);
			ifrit.setFaction(_user.getFaction());
			ifrit.m.OnDeathLootTable = [];
		}

		if (tile.IsVisibleForPlayer)
			this.Tactical.EventLog.log(::SSU.text(::SSU.Strings.ssu_afarit_stone_skill.Log, this.Const.UI.getColorizedEntityName(ifrit)));
	}

	function onCombatStarted()
	{
		local actor = this.getContainer().getActor();

		if (!actor.isPlacedOnMap())
			return;

		local tiles = [];
		this.Tactical.queryTilesInRange(actor.getTile(), 1, 3, false, [], function ( _tile, _tiles )
		{
			if (_tile.IsEmpty)
				_tiles.push(_tile);
		}, tiles);

		if (tiles.len() == 0)
			return;

		local tile = tiles[this.Math.rand(0, tiles.len() - 1)];
		local ifrit = this.Tactical.spawnEntity("scripts/entity/tactical/enemies/ssu_afarit_ifrit_medium", tile.Coords.X, tile.Coords.Y);
		ifrit.setFaction(actor.getFaction() == this.Const.Faction.Player ? this.Const.Faction.PlayerAnimals : actor.getFaction());
	}

});
