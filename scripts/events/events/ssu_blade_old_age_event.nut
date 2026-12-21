this.ssu_blade_old_age_event <- this.inherit("scripts/events/event", {
	m = {
		First = null,
		Second = null
	},
	function create()
	{
		this.m.ID = "event.ssu_blade_old_age";
		this.m.Title = ::SSU.Strings.ssu_blade_old_age_event.Title;
		this.m.Cooldown = 25.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = ::SSU.Strings.ssu_blade_old_age_event.Text1,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_blade_old_age_event.Option1,
					function getResult( _event )
					{
						return "B";
					}
				},
				{
					Text = ::SSU.Strings.ssu_blade_old_age_event.Option2,
					function getResult( _event )
					{
						return "C";
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.First.getImagePath());
				this.Characters.push(_event.m.Second.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = ::SSU.Strings.ssu_blade_old_age_event.Text2,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_blade_old_age_event.Option3,
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.First.getImagePath());
				this.Characters.push(_event.m.Second.getImagePath());
				_event.reward(this, 2, 1.0);
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = ::SSU.Strings.ssu_blade_old_age_event.Text3,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_blade_old_age_event.Option3,
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.First.getImagePath());
				this.Characters.push(_event.m.Second.getImagePath());
				_event.reward(this, 1, 2.0);
			}

		});
	}

	function reward( _screen, _resolve, _mood )
	{
		local pair = [this.m.First, this.m.Second];

		foreach (i, bro in pair)
		{
			bro.getFlags().increment("SsuBladeTalks");
			_screen.List.push(this.World.Assets.getOrigin().teach(bro, "Bravery", _resolve, "ui/icons/bravery.png", ::SSU.Strings.ssu_blade_old_age_event.Resolve));
			bro.improveMood(_mood, ::SSU.text(::SSU.Strings.ssu_blade_old_age_event.Mood, pair[1 - i].getName()));

			if (bro.getMoodState() >= this.Const.MoodState.Neutral)
			{
				_screen.List.push({
					id = 10,
					icon = this.Const.MoodStateIcon[bro.getMoodState()],
					text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
				});
			}
		}
	}

	function onUpdateScore()
	{
		if (!::SSU.Blade.isOrigin())
			return;

		local origin = this.World.Assets.getOrigin();
		local candidates = this.World.getPlayerRoster().getAll().filter(@(_, _bro) !::Legends.Traits.has(_bro, ::Legends.Trait.Player) && ::SSU.Blade.isSwordmaster(_bro) && origin.canLearn(_bro, "SsuBladeTalks"));

		if (candidates.len() < 2)
			return;

		local first = this.Math.rand(0, candidates.len() - 1);
		this.m.First = candidates.remove(first);
		this.m.Second = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Score = 25;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"first",
			this.m.First.getName()
		]);
		_vars.push([
			"second",
			this.m.Second.getName()
		]);
	}

	function onClear()
	{
		this.m.First = null;
		this.m.Second = null;
	}

});
