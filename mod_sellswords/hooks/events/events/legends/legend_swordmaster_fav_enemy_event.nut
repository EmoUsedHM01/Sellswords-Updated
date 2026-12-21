::SSU.HooksMod.hook("scripts/events/events/legends/legend_swordmaster_fav_enemy_event", function ( q ) {

	q.create = @(__original) function()
	{
		__original();

		foreach (screen in this.m.Screens)
		{
			if (screen.ID != "A")
				continue;

			local text = screen.Text;
			local start = screen.start;
			screen.start = function( _event )
			{
				this.Text = ::SSU.Blade.isOrigin() ? ::SSU.Strings.legend_swordmaster_fav_enemy_event.Text : text;
				start.call(this, _event);
			};
		}
	}

	q.onUpdateScore = @(__original) function()
	{
		__original();

		if (this.m.isValidForEncounter || !::SSU.Blade.isOrigin())
			return;

		if (!::World.getTime().IsDaytime || !this.checkTownProximity())
			return;

		local candidates = ::World.getPlayerRoster().getAll().filter(@(_, _bro) !::Legends.Traits.has(_bro, ::Legends.Trait.Player) && ::SSU.Blade.isSwordmaster(_bro) && _bro.getLevel() >= 6);

		if (candidates.len() == 0)
			return;

		local maxStrength = 0;

		foreach (bro in candidates)
		{
			local stats = ::Legends.FavoriteEnemy.getFavoriteEnemyStats(bro, this.m.EnemyCategory);

			if (stats.Strength > maxStrength)
				maxStrength = stats.Strength;
		}

		this.m.Candidates = candidates;
		this.m.Stats = ::Math.floor(maxStrength);
		this.m.isValidForEncounter = ::Time.getVirtualTimeF() > this.m.CooldownUntil;
		this.m.Score = 50;
	}

});
