this.ssu_blade_north_and_south_event <- this.inherit("scripts/events/event", {
	m = {
		Swordmaster = null,
		Bladedancer = null
	},
	function create()
	{
		this.m.ID = "event.ssu_blade_north_and_south";
		this.m.Title = ::SSU.Strings.ssu_blade_north_and_south_event.Title;
		this.m.Cooldown = 30.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = ::SSU.Strings.ssu_blade_north_and_south_event.Text,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_blade_north_and_south_event.Option,
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				local pair = [_event.m.Swordmaster, _event.m.Bladedancer];

				foreach (i, bro in pair)
				{
					this.Characters.push(bro.getImagePath());
					bro.getFlags().set("SsuBladeNorthSouth", true);
					bro.improveMood(1.0, ::SSU.text(::SSU.Strings.ssu_blade_north_and_south_event.Mood, pair[1 - i].getName()));

					if (bro.getMoodState() >= this.Const.MoodState.Neutral)
					{
						this.List.push({
							id = 10,
							icon = this.Const.MoodStateIcon[bro.getMoodState()],
							text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
						});
					}
				}
			}

		});
	}

	function onUpdateScore()
	{
		if (!::SSU.Blade.isOrigin())
			return;

		local brothers = this.World.getPlayerRoster().getAll().filter(@(_, _bro) !::Legends.Traits.has(_bro, ::Legends.Trait.Player) && !_bro.getFlags().has("SsuBladeNorthSouth"));
		local swordmasters = brothers.filter(@(_, _bro) ::Legends.Backgrounds.has(_bro, ::Legends.Background.Swordmaster));
		local bladedancers = brothers.filter(@(_, _bro) ::Legends.Backgrounds.has(_bro, ::Legends.Background.LegendBladedancer));

		if (swordmasters.len() == 0 || bladedancers.len() == 0)
			return;

		this.m.Swordmaster = swordmasters[this.Math.rand(0, swordmasters.len() - 1)];
		this.m.Bladedancer = bladedancers[this.Math.rand(0, bladedancers.len() - 1)];
		this.m.Score = 7;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"swordmaster",
			this.m.Swordmaster.getName()
		]);
		_vars.push([
			"bladedancer",
			this.m.Bladedancer.getName()
		]);
	}

	function onClear()
	{
		this.m.Swordmaster = null;
		this.m.Bladedancer = null;
	}

});
