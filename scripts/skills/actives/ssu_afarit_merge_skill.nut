this.ssu_afarit_merge_skill <- this.inherit("scripts/skills/actives/merge_golem_skill", {
	m = {},
	function create()
	{
		this.merge_golem_skill.create();
	}

	function isUsable()
	{
		if (!this.skill.isUsable())
		{
			return false;
		}

		local myTile = this.getContainer().getActor().getTile();
		local mySize = this.getContainer().getActor().getSize();
		local drops = 0;

		for( local i = 0; i < 6; i = ++i )
		{
			if (!myTile.hasNextTile(i))
			{
			}
			else
			{
				local tile = myTile.getNextTile(i);

				if (!tile.IsOccupiedByActor || tile.getEntity().getType() != this.Const.EntityType.SsuAfaritIfrit || tile.getEntity().getSize() != mySize)
				{
				}
				else
				{
					drops = ++drops;
				}
			}
		}

		return drops >= 2;
	}

	function onRemoveOthers( _originTile )
	{
		local drops = 0;
		local mySize = this.getContainer().getActor().getSize();

		for( local i = 0; i < 6; i = ++i )
		{
			if (!_originTile.hasNextTile(i))
			{
			}
			else
			{
				local tile = _originTile.getNextTile(i);

				if (!tile.IsOccupiedByActor || tile.getEntity().getType() != this.Const.EntityType.SsuAfaritIfrit || tile.getEntity().getSize() != mySize)
				{
				}
				else
				{
					tile.getEntity().fadeTo(this.createColor("ffffff00"), 150);
					this.Time.scheduleEvent(this.TimeUnit.Virtual, 200, function ( _entity )
					{
						_entity.setIsAlive(false);
						_entity.onRemovedFromMap();
						_entity.die();
					}, tile.getEntity());

					if (tile.IsVisibleForPlayer)
					{
						for( local i = 0; i < this.Const.Tactical.SandGolemParticles.len(); i = ++i )
						{
							this.Tactical.spawnParticleEffect(false, this.Const.Tactical.SandGolemParticles[i].Brushes, tile, this.Const.Tactical.SandGolemParticles[i].Delay, this.Const.Tactical.SandGolemParticles[i].Quantity, this.Const.Tactical.SandGolemParticles[i].LifeTimeQuantity, this.Const.Tactical.SandGolemParticles[i].SpawnRate, this.Const.Tactical.SandGolemParticles[i].Stages);
						}
					}

					drops = ++drops;

					if (drops >= 2)
					{
						break;
					}
				}
			}
		}
	}

});
