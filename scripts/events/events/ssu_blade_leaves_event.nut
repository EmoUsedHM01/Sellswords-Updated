this.ssu_blade_leaves_event <- this.inherit("scripts/events/event", {
	m = {
		Swordmaster = null,
		Crowns = 5000,
		ReturnChance = 50
	},
	function create()
	{
		this.m.ID = "event.ssu_blade_leaves";
		this.m.Title = ::SSU.Strings.ssu_blade_leaves_event.Title;
		this.m.Cooldown = 40.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = ::SSU.Strings.ssu_blade_leaves_event.Text,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_blade_leaves_event.Option,
					function getResult( _event )
					{
						_event.leave();
						return 0;
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Swordmaster.getImagePath());
				this.World.Assets.addMoney(_event.m.Crowns);
				this.List.push({
					id = 10,
					icon = "ui/items/supplies/money.png",
					text = ::SSU.text(::SSU.Strings.ssu_blade_leaves_event.Crowns, this.Const.UI.Color.PositiveEventValue, _event.m.Crowns)
				});
			}

		});
	}

	function leave()
	{
		local dude = this.m.Swordmaster;
		dude.getItems().transferToStash(this.World.Assets.getStash());

		if (this.Math.rand(1, 100) <= this.m.ReturnChance)
		{
			// those who are away wait in a roster kept under the ID of the player party
			if (!this.World.Flags.has("SsuBladeRosterID"))
			{
				local id = this.World.State.getPlayer().getID();
				this.World.createRoster(id);
				this.World.Flags.set("SsuBladeRosterID", id);
			}

			this.World.getRoster(this.World.Flags.get("SsuBladeRosterID")).add(dude);
			this.World.getPlayerRoster().remove(dude);
			this.World.Flags.set("SsuBladeAwayDay", this.World.getTime().Days);
		}
		else
		{
			dude.getSkills().onDeath(this.Const.FatalityType.None);
			this.World.getPlayerRoster().remove(dude);
		}

		this.m.Swordmaster = null;
	}

	function onUpdateScore()
	{
		if (!::SSU.Blade.isOrigin())
			return;

		if (this.World.Flags.has("SsuBladeAwayDay"))
			return;

		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() < 3)
			return;

		local candidates = brothers.filter(@(_, _bro) !::Legends.Traits.has(_bro, ::Legends.Trait.Player) && ::SSU.Blade.isSwordmaster(_bro) && _bro.getSkills().hasSkill("trait.old"));

		if (candidates.len() == 0)
			return;

		this.m.Swordmaster = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Score = 5;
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
	}

	function onClear()
	{
		this.m.Swordmaster = null;
	}

});
