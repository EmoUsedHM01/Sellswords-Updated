this.ssu_blade_returns_event <- this.inherit("scripts/events/event", {
	m = {
		Swordmaster = null,
		DaysAway = 60
	},
	function create()
	{
		this.m.ID = "event.ssu_blade_returns";
		this.m.Title = ::SSU.Strings.ssu_blade_returns_event.Title;
		this.m.Cooldown = 1.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = ::SSU.Strings.ssu_blade_returns_event.Text,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_blade_returns_event.Option,
					function getResult( _event )
					{
						_event.rejoin();
						return 0;
					}
				}
			],
			function start( _event )
			{
				local swordmaster = _event.m.Swordmaster;
				local old = swordmaster.getSkills().getSkillByID("trait.old");
				local icon = old != null ? old.getIcon() : "ui/icons/special.png";
				local wasInjured = swordmaster.getSkills().hasSkillOfType(this.Const.SkillType.Injury);
				_event.rejuvenate(swordmaster);
				this.Characters.push(swordmaster.getImagePath());
				this.List.push({
					id = 10,
					icon = icon,
					text = ::SSU.text(::SSU.Strings.ssu_blade_returns_event.Young, swordmaster.getName())
				});

				if (wasInjured)
				{
					this.List.push({
						id = 11,
						icon = "ui/icons/health.png",
						text = ::SSU.text(::SSU.Strings.ssu_blade_returns_event.Healed, swordmaster.getName())
					});
				}
			}

		});
	}

	function rejuvenate( _bro )
	{
		_bro.getSkills().removeByType(this.Const.SkillType.Injury);
		_bro.getSkills().removeByID("trait.old");
		_bro.getSkills().removeByID("trait.addict");
		_bro.getSkills().removeByID("effects.hangover");
		_bro.getSkills().removeByID("effects.exhausted");
		_bro.setHitpoints(_bro.getHitpointsMax());
		_bro.getFlags().set("PotionsUsed", 0);
		_bro.getFlags().set("IsRejuvinated", true);

		foreach (sprite in ["permanent_injury_1", "permanent_injury_2", "permanent_injury_3", "permanent_injury_4"])
		{
			_bro.getSprite(sprite).Visible = false;
			_bro.getSprite(sprite).resetBrush();
		}

		_bro.getSkills().update();
	}

	function getAwayRoster()
	{
		if (!this.World.Flags.has("SsuBladeRosterID"))
			return null;

		return this.World.getRoster(this.World.Flags.get("SsuBladeRosterID"));
	}

	function rejoin()
	{
		local dude = this.m.Swordmaster;
		this.World.getPlayerRoster().add(dude);
		this.getAwayRoster().remove(dude);
		this.World.Flags.remove("SsuBladeAwayDay");
		dude.improveMood(2.0, ::SSU.Strings.ssu_blade_returns_event.Mood);
		this.m.Swordmaster = null;
	}

	function onUpdateScore()
	{
		if (!::SSU.Blade.isOrigin() || !this.World.Flags.has("SsuBladeAwayDay"))
			return;

		if (this.World.getTime().Days - this.World.Flags.get("SsuBladeAwayDay") < this.m.DaysAway)
			return;

		if (this.World.getPlayerRoster().getSize() >= this.World.Assets.getBrothersMax())
			return;

		local roster = this.getAwayRoster();

		if (roster == null || roster.getAll().len() == 0)
		{
			this.World.Flags.remove("SsuBladeAwayDay");
			return;
		}

		this.m.Swordmaster = roster.getAll()[0];
		this.m.Score = 999;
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
