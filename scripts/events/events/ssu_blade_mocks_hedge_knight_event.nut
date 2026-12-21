this.ssu_blade_mocks_hedge_knight_event <- this.inherit("scripts/events/event", {
	m = {
		Swordmaster = null,
		HedgeKnight = null
	},
	function create()
	{
		this.m.ID = "event.ssu_blade_mocks_hedge_knight";
		this.m.Title = ::SSU.Strings.ssu_blade_mocks_hedge_knight_event.Title;
		this.m.Cooldown = 30.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = ::SSU.Strings.ssu_blade_mocks_hedge_knight_event.Text,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_blade_mocks_hedge_knight_event.Option,
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				local knight = _event.m.HedgeKnight;
				this.Characters.push(_event.m.Swordmaster.getImagePath());
				this.Characters.push(knight.getImagePath());
				knight.getFlags().set("SsuBladeMocked", true);
				this.List.push(this.World.Assets.getOrigin().teach(knight, "MeleeDefense", 2, "ui/icons/melee_defense.png", ::SSU.Strings.ssu_blade_mocks_hedge_knight_event.MeleeDefense));
				knight.worsenMood(1.0, ::SSU.Strings.ssu_blade_mocks_hedge_knight_event.Mood);

				if (knight.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[knight.getMoodState()],
						text = knight.getName() + this.Const.MoodStateEvent[knight.getMoodState()]
					});
				}
			}

		});
	}

	function onUpdateScore()
	{
		if (!::SSU.Blade.isOrigin())
			return;

		local brothers = this.World.getPlayerRoster().getAll().filter(@(_, _bro) !::Legends.Traits.has(_bro, ::Legends.Trait.Player));
		local swordmasters = brothers.filter(@(_, _bro) ::SSU.Blade.isSwordmaster(_bro));
		local knights = brothers.filter(@(_, _bro) ::Legends.Backgrounds.has(_bro, ::Legends.Background.HedgeKnight) && !_bro.getFlags().has("SsuBladeMocked"));

		if (swordmasters.len() == 0 || knights.len() == 0)
			return;

		this.m.Swordmaster = swordmasters[this.Math.rand(0, swordmasters.len() - 1)];
		this.m.HedgeKnight = knights[this.Math.rand(0, knights.len() - 1)];
		this.m.Score = 8;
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
			"hedgeknight",
			this.m.HedgeKnight.getName()
		]);
	}

	function onClear()
	{
		this.m.Swordmaster = null;
		this.m.HedgeKnight = null;
	}

});
