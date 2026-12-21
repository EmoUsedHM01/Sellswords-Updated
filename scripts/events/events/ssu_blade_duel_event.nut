this.ssu_blade_duel_event <- this.inherit("scripts/events/event", {
	m = {
		Master = null,
		Other = null,
		Winner = null,
		Loser = null
	},
	function create()
	{
		this.m.ID = "event.ssu_blade_duel";
		this.m.Title = ::SSU.Strings.ssu_blade_duel_event.Title;
		this.m.Cooldown = 15.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = ::SSU.Strings.ssu_blade_duel_event.Text1,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_blade_duel_event.Option1,
					function getResult( _event )
					{
						return "B";
					}
				},
				{
					Text = ::SSU.Strings.ssu_blade_duel_event.Option2,
					function getResult( _event )
					{
						return "C";
					}
				},
				{
					Text = ::SSU.Strings.ssu_blade_duel_event.Option3,
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Master.getImagePath());
				this.Characters.push(_event.m.Other.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = ::SSU.Strings.ssu_blade_duel_event.Text2,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_blade_duel_event.Option4,
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Master.getImagePath());
				this.Characters.push(_event.m.Other.getImagePath());

				foreach (bro in [_event.m.Master, _event.m.Other])
				{
					bro.getFlags().increment("SsuBladeDuels");
					this.List.push(::World.Assets.getOrigin().teach(bro, "MeleeSkill", 2, "ui/icons/melee_skill.png", ::SSU.Strings.ssu_blade_duel_event.MeleeSkill));
				}
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = ::SSU.Strings.ssu_blade_duel_event.Text3,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_blade_duel_event.Option4,
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				local winner = _event.m.Master;
				local loser = _event.m.Other;

				if (this.Math.rand(1, winner.getCurrentProperties().getMeleeSkill() + loser.getCurrentProperties().getMeleeSkill()) > winner.getCurrentProperties().getMeleeSkill())
				{
					winner = _event.m.Other;
					loser = _event.m.Master;
				}

				this.Characters.push(winner.getImagePath());
				this.Characters.push(loser.getImagePath());
				winner.getFlags().increment("SsuBladeDuels");
				loser.getFlags().increment("SsuBladeDuels");
				this.List.push(::World.Assets.getOrigin().teach(winner, "MeleeSkill", 2, "ui/icons/melee_skill.png", ::SSU.Strings.ssu_blade_duel_event.MeleeSkill));
				this.List.push(::World.Assets.getOrigin().teach(winner, "MeleeDefense", 2, "ui/icons/melee_defense.png", ::SSU.Strings.ssu_blade_duel_event.MeleeDefense));
				this.List.push(::World.Assets.getOrigin().teach(loser, "Bravery", -2, "ui/icons/bravery.png", ::SSU.Strings.ssu_blade_duel_event.Resolve));
				loser.addLightInjury();
				this.List.push({
					id = 10,
					icon = "ui/icons/days_wounded.png",
					text = loser.getName() + ::SSU.Strings.ssu_blade_duel_event.Wounded
				});
				_event.m.Winner = winner;
				_event.m.Loser = loser;
			}

		});
	}

	function onUpdateScore()
	{
		if (!::SSU.Blade.isOrigin())
			return;

		local origin = this.World.Assets.getOrigin();
		local brothers = this.World.getPlayerRoster().getAll().filter(@(_, _bro) !::Legends.Traits.has(_bro, ::Legends.Trait.Player) && origin.canLearn(_bro, "SsuBladeDuels"));
		local masters = brothers.filter(@(_, _bro) ::SSU.Blade.isSwordmaster(_bro));

		if (masters.len() == 0 || brothers.len() < 2)
			return;

		local master = masters[this.Math.rand(0, masters.len() - 1)];
		local others = brothers.filter(@(_, _bro) _bro.getID() != master.getID());
		this.m.Master = master;
		this.m.Other = others[this.Math.rand(0, others.len() - 1)];
		this.m.Score = 50;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"master",
			this.m.Master.getName()
		]);
		_vars.push([
			"other",
			this.m.Other.getName()
		]);

		if (this.m.Winner != null)
		{
			_vars.push([
				"winner",
				this.m.Winner.getName()
			]);
			_vars.push([
				"loser",
				this.m.Loser.getName()
			]);
		}
	}

	function onClear()
	{
		this.m.Master = null;
		this.m.Other = null;
		this.m.Winner = null;
		this.m.Loser = null;
	}

});
