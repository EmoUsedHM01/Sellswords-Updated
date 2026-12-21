::SSU.HooksMod.hook("scripts/events/events/dlc2/location/fountain_of_youth_event", function ( q ) {

	q.create = @(__original) function()
	{
		__original();

		this.m.Screens.push({
			ID = "SsuBlade",
			Text = ::SSU.Strings.fountain_of_youth_event.Text,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.fountain_of_youth_event.Option,
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
							this.World.State.getLastLocation().setVisited(false);

						return 0;
					}
				}
			],
			function start( _event )
			{
			}

		});
	}

	q.onDetermineStartScreen = @(__original) function()
	{
		return ::SSU.Blade.isOrigin() ? "SsuBlade" : __original();
	}

});
