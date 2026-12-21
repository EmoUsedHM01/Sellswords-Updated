this.ssu_blade_cheers_retired_soldier_event <- this.inherit("scripts/events/event", {
	m = {
		Swordmaster = null,
		Soldier = null
	},
	function create()
	{
		this.m.ID = "event.ssu_blade_cheers_retired_soldier";
		this.m.Title = ::SSU.Strings.ssu_blade_cheers_retired_soldier_event.Title;
		this.m.Cooldown = 30.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = ::SSU.Strings.ssu_blade_cheers_retired_soldier_event.Text,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_blade_cheers_retired_soldier_event.Option,
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				local soldier = _event.m.Soldier;
				this.Characters.push(_event.m.Swordmaster.getImagePath());
				this.Characters.push(soldier.getImagePath());
				soldier.getFlags().set("SsuBladeCheered", true);
				this.List.push(this.World.Assets.getOrigin().teach(soldier, "Bravery", this.Math.rand(2, 4), "ui/icons/bravery.png", ::SSU.Strings.ssu_blade_cheers_retired_soldier_event.Resolve));
				soldier.improveMood(1.0, ::SSU.text(::SSU.Strings.ssu_blade_cheers_retired_soldier_event.Mood, _event.m.Swordmaster.getName()));

				if (soldier.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[soldier.getMoodState()],
						text = soldier.getName() + this.Const.MoodStateEvent[soldier.getMoodState()]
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
		local soldiers = brothers.filter(@(_, _bro) ::Legends.Backgrounds.has(_bro, ::Legends.Background.RetiredSoldier) && !_bro.getFlags().has("SsuBladeCheered"));

		if (swordmasters.len() == 0 || soldiers.len() == 0)
			return;

		this.m.Swordmaster = swordmasters[this.Math.rand(0, swordmasters.len() - 1)];
		this.m.Soldier = soldiers[this.Math.rand(0, soldiers.len() - 1)];
		this.m.Score = 15;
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
			"soldier",
			this.m.Soldier.getName()
		]);
	}

	function onClear()
	{
		this.m.Swordmaster = null;
		this.m.Soldier = null;
	}

});
