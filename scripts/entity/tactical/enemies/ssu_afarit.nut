this.ssu_afarit <- this.inherit("scripts/entity/tactical/enemies/sand_golem", {
	m = {},
	function create()
	{
		this.sand_golem.create();
		this.m.Type = this.Const.EntityType.SsuAfarit;
		this.m.Name = this.Const.Strings.EntityName[this.m.Type];
		this.m.XP = 1500;
		this.m.IsGeneratingKillName = false;
	}

	function onInit()
	{
		this.sand_golem.onInit();
		this.sand_golem.grow(true);
		this.sand_golem.grow(true);
		this.m.Size = 4;
		local b = this.m.BaseProperties;
		b.ActionPoints += 3;
		b.Hitpoints += 800;
		b.MeleeSkill += 20;
		b.RangedSkill += 30;
		b.MeleeDefense += 15;
		b.RangedDefense -= 15;
		b.Initiative -= 30;
		b.Armor[0] = 520;
		b.Armor[1] = 520;
		b.ArmorMax[0] = 520;
		b.ArmorMax[1] = 520;
		b.IsImmuneToKnockBackAndGrab = true;
		this.m.Hitpoints = b.Hitpoints;
		local body = this.getSprite("body");
		body.setBrush("ssu_bust_afarit_body");
		body.Color = this.createColor("#ffffff");
		body.Saturation = 1.0;
		this.m.Skills.removeByID("actives.merge_golem");
		this.m.Skills.removeByID("actives.throw_golem");
		this.m.Skills.add(this.new("scripts/skills/actives/ssu_afarit_boss_throw_skill"));
		::Legends.Perks.grant(this, ::Legends.Perk.BattleForged);
		::Legends.Perks.grant(this, ::Legends.Perk.LegendClarity);
		this.m.Skills.update();
	}

	function grow( _instant = false )
	{
	}

	function shrink( _instant = false )
	{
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
					local rock = this.Tactical.spawnEntity("scripts/entity/tactical/enemies/sand_golem", tile.Coords.X, tile.Coords.Y);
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

					rock.grow(true);
					rock.grow(true);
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

		local deathLoot = this.getItems().getDroppableLoot(_killer);
		local tileLoot = this.getLootForTile(_killer, deathLoot);
		this.dropLoot(_tile, tileLoot, !flip);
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

		local rock = this.Tactical.spawnEntity("scripts/entity/tactical/enemies/sand_golem", _tile.Coords.X, _tile.Coords.Y);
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

		rock.grow(true);
		rock.grow(true);
	}

});
