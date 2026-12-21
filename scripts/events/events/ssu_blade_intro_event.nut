this.ssu_blade_intro_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.ssu_blade_scenario_intro";
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = ::SSU.Strings.ssu_blade_intro_event.Text1,
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_blade_intro_event.Option1,
					function getResult( _event )
					{
						return "B";
					}
				}
			],
			function start( _event )
			{
				this.Banner = "ui/banners/" + this.World.Assets.getBanner() + "s.png";
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = ::SSU.Strings.ssu_blade_intro_event.Text2,
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_blade_intro_event.Option2,
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				this.Banner = "ui/banners/" + this.World.Assets.getBanner() + "s.png";
				this.Characters.push(this.World.getPlayerRoster().getAll()[0].getImagePath());
			}

		});
	}

	function onUpdateScore()
	{
		return;
	}

	function onPrepare()
	{
		this.m.Title = ::SSU.Strings.ssu_blade_intro_event.Title;
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"blade",
			this.World.getPlayerRoster().getAll()[0].getName()
		]);
	}

	function onClear()
	{
	}

});
