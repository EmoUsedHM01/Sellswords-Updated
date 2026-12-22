this.ssu_afarit_ifrit <- this.inherit("scripts/entity/tactical/enemies/sand_golem", {
	m = {},
	function create()
	{
		this.sand_golem.create();
		this.m.Type = this.Const.EntityType.SsuAfaritIfrit;
		this.m.Name = this.Const.Strings.EntityName[this.m.Type];
		this.m.XP = 0;
		this.m.OnDeathLootTable = [];
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/ssu_afarit_ifrit_agent");
		this.m.AIAgent.setActor(this);
	}

	function onInit()
	{
		this.sand_golem.onInit();
		this.m.Skills.removeByID("actives.merge_golem");
		this.m.Skills.removeByID("actives.throw_golem");
		this.m.Skills.add(this.new("scripts/skills/actives/ssu_afarit_merge_skill"));
		this.m.Skills.add(this.new("scripts/skills/actives/ssu_afarit_throw_skill"));
	}

	function getLootForTile( _killer, _loot )
	{
		return _loot;
	}

	function onDeath( _killer, _skill, _tile, _fatalityType )
	{
		this.m.BackupFaction = this.getFaction();
		this.m.BackupWorldParty = this.m.WorldTroop != null && ("Party" in this.m.WorldTroop) && this.m.WorldTroop.Party != null && !this.m.WorldTroop.Party.isNull() ? this.m.WorldTroop.Party : null;

		if (_tile != null && this.getSize() > 1)
		{
			local freeTiles = [];

			for( local i = 0; i < 6; i = ++i )
			{
				if (!_tile.hasNextTile(i))
				{
				}
				else
				{
					local nextTile = _tile.getNextTile(i);

					if (nextTile.Level > _tile.Level + 1)
					{
					}
					else if (nextTile.IsEmpty)
					{
						freeTiles.push(nextTile);
					}
				}
			}

			if (freeTiles.len() != 0)
			{
				local n = 2;
				while (--n >= 0 && freeTiles.len() >= 1)
				{
					local r = this.Math.rand(0, freeTiles.len() - 1);
					local tile = freeTiles[r];
					freeTiles.remove(r);
					local rock = this.Tactical.spawnEntity("scripts/entity/tactical/enemies/ssu_afarit_ifrit", tile.Coords.X, tile.Coords.Y);
					rock.setFaction(this.getFaction());

					if (this.getWorldTroop() != null && ("Party" in this.getWorldTroop()) && this.getWorldTroop().Party != null && !this.m.WorldTroop.Party.isNull())
					{
						local e;

						if (this.getSize() == 3)
						{
							e = this.Const.World.Common.addTroop(this.getWorldTroop().Party.get(), {
								Type = this.Const.World.Spawn.Troops.SandGolemMEDIUM
							}, false);
						}
						else
						{
							e = this.Const.World.Common.addTroop(this.getWorldTroop().Party.get(), {
								Type = this.Const.World.Spawn.Troops.SandGolem
							}, false);
						}

						rock.setWorldTroop(e);
					}

					rock.getSprite("body").Color = this.getSprite("body").Color;
					rock.getSprite("body").Saturation = this.getSprite("body").Saturation;

					if (tile.IsVisibleForPlayer)
					{
						for( local i = 0; i < this.Const.Tactical.SandGolemParticles.len(); i = ++i )
						{
							this.Tactical.spawnParticleEffect(false, this.Const.Tactical.SandGolemParticles[i].Brushes, tile, this.Const.Tactical.SandGolemParticles[i].Delay, this.Const.Tactical.SandGolemParticles[i].Quantity, this.Const.Tactical.SandGolemParticles[i].LifeTimeQuantity, this.Const.Tactical.SandGolemParticles[i].SpawnRate, this.Const.Tactical.SandGolemParticles[i].Stages);
						}
					}

					if (this.getSize() == 3)
					{
						rock.grow(true);
					}
				}

				if (n > 0)
				{
					this.m.IsSpawningOnTile = true;
				}
			}
			else
			{
				this.m.IsSpawningOnTile = true;
			}
		}
		else
		{
			this.m.IsSpawningOnTile = true;
		}

		local flip = this.Math.rand(0, 100) < 50;
		local sprite_body = this.getSprite("body");

		if (_tile != null)
		{
			local decal;
			local skin = this.getSprite("body");
			this.m.IsCorpseFlipped = flip;
			decal = _tile.spawnDetail(sprite_body.getBrush().Name + "_dead", this.Const.Tactical.DetailFlag.Corpse, flip);
			decal.Color = skin.Color;
			decal.Saturation = skin.Saturation;
			decal.Scale = 0.9;
			decal.setBrightness(0.9);
			this.spawnTerrainDropdownEffect(_tile);
		}

		local corpse = this.generateCorpse(_tile, _fatalityType, _killer);

		if (_tile == null)
		{
			this.Tactical.Entities.addUnplacedCorpse(corpse);
		}
		else
		{
			_tile.Properties.set("Corpse", corpse);
			this.Tactical.Entities.addCorpse(_tile);
		}

		this.actor.onDeath(_killer, _skill, _tile, _fatalityType);
	}

	function onAfterDeath( _tile )
	{
		if (!this.m.IsSpawningOnTile)
		{
			return;
		}

		if (this.getSize() == 1)
		{
			return;
		}

		local rock = this.Tactical.spawnEntity("scripts/entity/tactical/enemies/ssu_afarit_ifrit", _tile.Coords.X, _tile.Coords.Y);
		rock.setFaction(this.m.BackupFaction);

		if (this.m.BackupWorldParty != null)
		{
			local e;

			if (this.getSize() == 3)
			{
				e = this.Const.World.Common.addTroop(this.m.BackupWorldParty.get(), {
					Type = this.Const.World.Spawn.Troops.SandGolemMEDIUM
				}, false);
			}
			else
			{
				e = this.Const.World.Common.addTroop(this.m.BackupWorldParty.get(), {
					Type = this.Const.World.Spawn.Troops.SandGolem
				}, false);
			}

			rock.setWorldTroop(e);
		}

		if (this.getSize() == 3)
		{
			rock.grow(true);
		}
	}

});
