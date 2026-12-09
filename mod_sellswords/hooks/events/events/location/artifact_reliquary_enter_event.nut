::Mod_Sellswords.HooksMod.hook("scripts/events/events/location/artifact_reliquary_enter_event", function ( q ) {

	q.create = @(__original) function()
	{
		__original();

		foreach (screen in this.m.Screens)
		{
			if (screen.ID != "Victory") continue;

			local start = screen.start;
			screen.start = function( _event )
			{
				start(_event);

				// the vanilla flail that was just handed out is swapped for the SSU one
				local stash = this.World.Assets.getStash();

				foreach (item in stash.getItems())
				{
					if (item == null || item.getID() != "weapon.miasma_flail") continue;

					stash.remove(item);
					this.List.pop();
					break;
				}

				stash.makeEmptySlots(1);
				local item = this.new("scripts/items/weapons/special/ssu_legendary_flail");
				stash.add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "You gain the " + item.getName()
				});
			}
		}
	}

});