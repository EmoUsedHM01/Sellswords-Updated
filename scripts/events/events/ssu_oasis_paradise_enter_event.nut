this.ssu_oasis_paradise_enter_event <- ::inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.location.ssu_oasis_paradise_enter";
		this.m.Title = ::SSU.Strings.ssu_oasis_paradise_enter_event.Title;
		this.m.Cooldown = 999999.0 * ::World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = ::SSU.Strings.ssu_oasis_paradise_enter_event.Text,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_oasis_paradise_enter_event.OptionFight,
					function getResult( _event )
					{
						return "Fight";
					}

				},
				{
					Text = ::SSU.Strings.ssu_oasis_paradise_enter_event.OptionLeave,
					function getResult( _event )
					{
						if (::World.State.getLastLocation() != null)
							::World.State.getLastLocation().setVisited(false);

						return 0;
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "Fight",
			Text = ::SSU.Strings.ssu_oasis_paradise_enter_event.TextFight,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_oasis_paradise_enter_event.OptionToArms,
					function getResult( _event )
					{
						if (::World.State.getLastLocation() != null)
							::World.State.getLastLocation().setVisited(false);

						_event.startCombat();
						return 0;
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "Victory",
			Text = ::SSU.Strings.ssu_oasis_paradise_enter_event.TextVictory,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_oasis_paradise_enter_event.OptionVictory,
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Title = ::SSU.Strings.ssu_oasis_paradise_enter_event.TitleAfter;

				if (::World.State.getLastLocation() != null)
					::World.State.getLastLocation().die();
			}

		});
		this.m.Screens.push({
			ID = "Defeat",
			Text = ::SSU.Strings.ssu_oasis_paradise_enter_event.TextDefeat,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_oasis_paradise_enter_event.OptionDefeat,
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Title = ::SSU.Strings.ssu_oasis_paradise_enter_event.TitleAfter;

				if (::World.State.getLastLocation() != null)
					::World.State.getLastLocation().setVisited(false);
			}

		});
	}

	function addTroops( _entities, _troop, _num, _row, _faction )
	{
		for (local i = 0; i < _num; ++i)
		{
			_entities.push({
				ID = _troop.ID,
				Variant = 0,
				Row = _row,
				Script = _troop.Script,
				Faction = _faction
			});
		}
	}

	function startCombat()
	{
		local troops = ::Const.World.Spawn.Troops;
		local nomads = ::World.FactionManager.getFactionOfType(::Const.FactionType.OrientalBandits).getID();
		local p = ::World.State.getLocalCombatProperties(::World.State.getPlayer().getPos());
		p.CombatID = "OasisParadise";
		p.TerrainTemplate = "tactical.ssu_oasis_paradise";
		p.LocationTemplate = clone ::Const.Tactical.LocationTemplate;
		p.PlayerDeploymentType = ::Const.Tactical.DeploymentType.Line;
		p.EnemyDeploymentType = ::Const.Tactical.DeploymentType.Line;
		p.Music = ::Const.Music.OrientalBanditTracks;
		p.Entities = [];

		// the Ifrits hold the foot of the slope, the nomads shoot over them from above
		this.addTroops(p.Entities, troops.SandGolem, 6, 0, nomads);
		this.addTroops(p.Entities, troops.SandGolemMEDIUM, 4, 1, nomads);
		this.addTroops(p.Entities, troops.SandGolemHIGH, 2, 1, nomads);
		this.addTroops(p.Entities, troops.SsuAfarit, 1, 2, nomads);
		this.addTroops(p.Entities, troops.NomadSlinger, 5, 3, nomads);
		this.addTroops(p.Entities, troops.NomadArcher, 5, 3, nomads);
		this.addTroops(p.Entities, troops.DesertStalker, 3, 4, nomads);
		this.addTroops(p.Entities, troops.SsuNomadBlessed, 4, 4, nomads);
		this.addTroops(p.Entities, troops.SsuNomadHolyLeader, 1, 5, nomads);

		this.registerToShowAfterCombat("Victory", "Defeat");
		::World.State.startScriptedCombat(p, false, false, false);
	}

	function onUpdateScore()
	{
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
	}

	function onClear()
	{
	}

});
