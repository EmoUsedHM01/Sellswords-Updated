this.ssu_afarit_throw_skill <- this.inherit("scripts/skills/actives/throw_golem_skill", {
	m = {},
	function create()
	{
		this.throw_golem_skill.create();
	}

	function onSpawn( _data )
	{
		local freeTiles = [];
		local lucky = this.Math.rand(1, 100) <= 20;

		if (_data.TargetTile.IsEmpty)
		{
			freeTiles.push({
				Tile = _data.TargetTile,
				Score = 1
			});
		}
		else
		{
			for( local i = 0; i < 6; i = ++i )
			{
				if (!_data.TargetTile.hasNextTile(i))
				{
				}
				else
				{
					local nextTile = _data.TargetTile.getNextTile(i);

					if (nextTile.Level > _data.TargetTile.Level + 1)
					{
					}
					else if (nextTile.IsEmpty)
					{
						local score = 1;

						if (lucky)
						{
							for( local j = 0; j < 6; j = ++j )
							{
								if (!nextTile.hasNextTile(j))
								{
								}
								else
								{
									local veryNextTile = nextTile.getNextTile(j);

									if (veryNextTile.IsOccupiedByActor && veryNextTile.getEntity().getType() == this.Const.EntityType.SsuAfaritIfrit && veryNextTile.getEntity().getSize() == 1)
									{
										score = score + 5;
									}
								}
							}
						}

						freeTiles.push({
							Tile = nextTile,
							Score = score
						});
					}
				}
			}
		}

		if (lucky)
		{
			freeTiles.sort(function ( _a, _b )
			{
				if (_a.Score > _b.Score)
				{
					return -1;
				}
				else if (_a.Score < _b.Score)
				{
					return 1;
				}

				return 0;
			});
		}
		else
		{
			freeTiles[0] = freeTiles[this.Math.rand(0, freeTiles.len() - 1)];
		}

		if (freeTiles.len() != 0)
		{
			local rock = this.Tactical.spawnEntity("scripts/entity/tactical/enemies/ssu_afarit_ifrit", freeTiles[0].Tile.Coords.X, freeTiles[0].Tile.Coords.Y);
			rock.setFaction(_data.User.getFaction());

			if (_data.User.getWorldTroop() != null && ("Party" in _data.User.getWorldTroop()) && _data.User.getWorldTroop().Party != null)
			{
				local e = this.Const.World.Common.addTroop(_data.User.getWorldTroop().Party.get(), {
					Type = this.Const.World.Spawn.Troops.SandGolem
				}, false);
				rock.setWorldTroop(e);
			}

			rock.getSprite("body").Color = _data.User.getSprite("body").Color;
			rock.getSprite("body").Saturation = _data.User.getSprite("body").Saturation;
			freeTiles = [];

			for( local i = 0; i < 6; i = ++i )
			{
				if (!_data.User.getTile().hasNextTile(i))
				{
				}
				else
				{
					local nextTile = _data.User.getTile().getNextTile(i);

					if (nextTile.Level > _data.User.getTile().Level + 1)
					{
					}
					else if (nextTile.IsEmpty)
					{
						local score = 1;

						for( local j = 0; j < 6; j = ++j )
						{
							if (!nextTile.hasNextTile(j))
							{
							}
							else
							{
								local veryNextTile = nextTile.getNextTile(j);

								if (veryNextTile.IsOccupiedByActor && veryNextTile.getEntity().getType() == this.Const.EntityType.SsuAfaritIfrit && veryNextTile.getEntity().getSize() == _data.User.getSize() - 1)
								{
									score = score + 5;
								}
							}
						}

						freeTiles.push({
							Tile = nextTile,
							Score = score
						});
					}
				}
			}

			freeTiles.sort(function ( _a, _b )
			{
				if (_a.Score > _b.Score)
				{
					return -1;
				}
				else if (_a.Score < _b.Score)
				{
					return 1;
				}

				return 0;
			});

			if (freeTiles.len() != 0)
			{
				_data.User.shrink();
				_data.User.setHitpoints(_data.User.getHitpointsMax());
				_data.User.getBaseProperties().Armor[0] = _data.User.getBaseProperties().ArmorMax[0];
				_data.User.getBaseProperties().Armor[1] = _data.User.getBaseProperties().ArmorMax[1];

				if (_data.User.getTile().IsVisibleForPlayer)
				{
					for( local i = 0; i < this.Const.Tactical.SandGolemParticles.len(); i = ++i )
					{
						this.Tactical.spawnParticleEffect(false, this.Const.Tactical.SandGolemParticles[i].Brushes, _data.User.getTile(), this.Const.Tactical.SandGolemParticles[i].Delay, this.Const.Tactical.SandGolemParticles[i].Quantity, this.Const.Tactical.SandGolemParticles[i].LifeTimeQuantity, this.Const.Tactical.SandGolemParticles[i].SpawnRate, this.Const.Tactical.SandGolemParticles[i].Stages);
					}
				}
			}

			local n = 0;

			if (_data.User.getSize() == 2)
			{
				n = 1;
			}

			n = --n;

			while (n >= 0 && freeTiles.len() >= 1)
			{
				local tile = freeTiles[0].Tile;
				freeTiles.remove(0);
				local rock = this.Tactical.spawnEntity("scripts/entity/tactical/enemies/ssu_afarit_ifrit_medium", tile.Coords.X, tile.Coords.Y);
				rock.setFaction(_data.User.getFaction());

				if (_data.User.getWorldTroop() != null && ("Party" in _data.User.getWorldTroop()) && _data.User.getWorldTroop().Party != null)
				{
					local e = this.Const.World.Common.addTroop(_data.User.getWorldTroop().Party.get(), {
						Type = this.Const.World.Spawn.Troops.SandGolemMEDIUM
					}, false);
					rock.setWorldTroop(e);
				}

				rock.getSprite("body").Color = _data.User.getSprite("body").Color;
				rock.getSprite("body").Saturation = _data.User.getSprite("body").Saturation;

				if (tile.IsVisibleForPlayer)
				{
					for( local i = 0; i < this.Const.Tactical.SandGolemParticles.len(); i = ++i )
					{
						this.Tactical.spawnParticleEffect(false, this.Const.Tactical.SandGolemParticles[i].Brushes, tile, this.Const.Tactical.SandGolemParticles[i].Delay, this.Const.Tactical.SandGolemParticles[i].Quantity, this.Const.Tactical.SandGolemParticles[i].LifeTimeQuantity, this.Const.Tactical.SandGolemParticles[i].SpawnRate, this.Const.Tactical.SandGolemParticles[i].Stages);
					}
				}
			}

			if (_data.User.getSize() == 2)
			{
				n = 2;
			}
			else
			{
				n = 1;
			}

			n = --n;

			while (n >= 0 && freeTiles.len() >= 1)
			{
				local tile = freeTiles[0].Tile;
				freeTiles.remove(0);
				local rock = this.Tactical.spawnEntity("scripts/entity/tactical/enemies/ssu_afarit_ifrit", tile.Coords.X, tile.Coords.Y);
				rock.setFaction(_data.User.getFaction());

				if (_data.User.getWorldTroop() != null && ("Party" in _data.User.getWorldTroop()) && _data.User.getWorldTroop().Party != null)
				{
					local e = this.Const.World.Common.addTroop(_data.User.getWorldTroop().Party.get(), {
						Type = this.Const.World.Spawn.Troops.SandGolem
					}, false);
					rock.setWorldTroop(e);
				}

				rock.getSprite("body").Color = _data.User.getSprite("body").Color;
				rock.getSprite("body").Saturation = _data.User.getSprite("body").Saturation;

				if (tile.IsVisibleForPlayer)
				{
					for( local i = 0; i < this.Const.Tactical.SandGolemParticles.len(); i = ++i )
					{
						this.Tactical.spawnParticleEffect(false, this.Const.Tactical.SandGolemParticles[i].Brushes, tile, this.Const.Tactical.SandGolemParticles[i].Delay, this.Const.Tactical.SandGolemParticles[i].Quantity, this.Const.Tactical.SandGolemParticles[i].LifeTimeQuantity, this.Const.Tactical.SandGolemParticles[i].SpawnRate, this.Const.Tactical.SandGolemParticles[i].Stages);
					}
				}
			}
		}
	}

});
