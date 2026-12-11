::Mod_Sellswords.HooksMod.hook("scripts/events/events/dlc4/location/tundra_elk_destroyed_event", function ( q ) {

	q.create = @(__original) function()
	{
		__original();

		foreach (screen in this.m.Screens)
		{
			if (screen.ID != "A") continue;

			screen.Text += ::Mod_Sellswords.Strings.tundra_elk_destroyed_event.Hint;
			local start = screen.start;
			screen.start = function( _event )
			{
				start(_event);
				this.World.Flags.set("SsuIceCaveReturn", true);

				foreach (location in this.World.EntityManager.getLocations())
				{
					if (location.getTypeID() == "location.icy_cave_location")
					{
						location.setVisited(false);
						break;
					}
				}
			}
		}
	}

});
