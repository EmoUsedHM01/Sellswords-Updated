::Mod_Sellswords.HooksMod.hook("scripts/events/events/location/abandoned_village_enter_event", function ( q ) {

	q.create = @(__original) function()
	{
		__original();

		foreach (screen in this.m.Screens)
		{
			if (screen.ID != "Victory") continue;

			screen.start = function( _event )
			{
				_event.m.Title = "After the battle...";
				this.World.Assets.getStash().makeEmptySlots(1);
				local item = this.new("scripts/items/ammo/ssu_quiver_of_phantom_arrows");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.abandoned_village_enter_event.Tooltip, item.getName())
				});

				foreach (location in this.World.EntityManager.getLocations())
				{
					if (location.getTypeID() == "location.artifact_reliquary")
					{
						location.setVisibilityMult(1.0);
						this.World.uncoverFogOfWar(location.getTile().Pos, 700.0);
						location.setDiscovered(true);
						this.World.getCamera().moveTo(location);
						location.onUpdate();
						break;
					}
				}

				if (this.World.State.getLastLocation() != null)
				{
					this.World.State.getLastLocation().die();
				}
			}
		}
	}

});
