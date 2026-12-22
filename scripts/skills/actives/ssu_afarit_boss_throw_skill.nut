this.ssu_afarit_boss_throw_skill <- this.inherit("scripts/skills/actives/throw_golem_skill", {
	m = {},
	function create()
	{
		this.throw_golem_skill.create();
	}

	function isUsable()
	{
		return this.skill.isUsable();
	}

	function onSpawn( _data )
	{
		local target = _data.TargetTile;
		local tiles = [];

		if (target.IsEmpty)
		{
			tiles.push(target);
		}
		else
		{
			for (local i = 0; i < 6; ++i)
			{
				if (!target.hasNextTile(i))
					continue;

				local tile = target.getNextTile(i);

				if (tile.IsEmpty && tile.Level <= target.Level + 1)
					tiles.push(tile);
			}
		}

		if (tiles.len() == 0)
			return;

		local user = _data.User;
		local tile = tiles[::Math.rand(0, tiles.len() - 1)];
		local rock = ::Tactical.spawnEntity("scripts/entity/tactical/enemies/sand_golem", tile.Coords.X, tile.Coords.Y);
		rock.setFaction(user.getFaction());

		if (user.getWorldTroop() != null && ("Party" in user.getWorldTroop()) && user.getWorldTroop().Party != null && !user.getWorldTroop().Party.isNull())
		{
			rock.setWorldTroop(::Const.World.Common.addTroop(user.getWorldTroop().Party.get(), {
				Type = ::Const.World.Spawn.Troops.SandGolem
			}, false));
		}

		rock.getSprite("body").Color = user.getSprite("body").Color;
		rock.getSprite("body").Saturation = user.getSprite("body").Saturation;

		if (tile.IsVisibleForPlayer)
		{
			foreach (particles in ::Const.Tactical.SandGolemParticles)
			{
				::Tactical.spawnParticleEffect(false, particles.Brushes, tile, particles.Delay, particles.Quantity, particles.LifeTimeQuantity, particles.SpawnRate, particles.Stages);
			}
		}
	}

});
