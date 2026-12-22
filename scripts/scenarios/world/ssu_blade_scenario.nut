this.ssu_blade_scenario <- this.inherit("scripts/scenarios/world/starting_scenario", {
	m = {
		CombatBackgrounds = {},
		MaxLessons = 5
	},
	function create()
	{
		this.m.ID = "scenario.ssu_blade";
		this.m.Name = ::SSU.Strings.ssu_blade_scenario.Name;
		this.m.Description = ::SSU.Strings.ssu_blade_scenario.Description;
		this.m.Difficulty = 2;
		this.m.Order = 711;
		this.m.StartingRosterTier = this.Const.Roster.getTierForSize(3);
		this.m.StartingBusinessReputation = 300;
		this.setRosterReputationTiers(this.Const.Roster.createReputationTiers(this.m.StartingBusinessReputation));
	}

	function onSpawnAssets()
	{
		local roster = ::World.getPlayerRoster();
		local bro = roster.create("scripts/entity/tactical/player");
		bro.m.HireTime = ::Time.getVirtualTimeF();
		bro.setStartValuesEx([::Legends.Background.SsuTheBlade]);
		bro.getBackground().buildDescription(true);
		bro.setTitle(::SSU.Strings.ssu_blade_scenario.Title);
		bro.getSprite("miniboss").setBrush("bust_miniboss");
		::Legends.Traits.grant(bro, ::Legends.Trait.Player);
		bro.getFlags().set("IsPlayerCharacter", true);
		bro.setPlaceInFormation(4);
		bro.m.PerkPoints = 4;
		bro.m.LevelUps = 4;
		bro.m.Level = 5;
		bro.setVeteranPerks(2);
		bro.m.Talents = [];
		bro.m.Attributes = [];
		local talents = bro.getTalents();
		talents.resize(::Const.Attributes.COUNT, 0);
		talents[::Const.Attributes.MeleeSkill] = 3;
		talents[::Const.Attributes.MeleeDefense] = 2;
		talents[::Const.Attributes.Initiative] = 3;
		bro.fillAttributeLevelUpValues(::Const.XP.MaxLevelWithPerkpoints - 1);
		bro.improveMood(2.5, ::SSU.Strings.ssu_blade_scenario.IntroMood);

		::World.Assets.addBusinessReputation(this.m.StartingBusinessReputation);
		::World.Assets.getStash().add(::new("scripts/items/supplies/smoked_ham_item"));
		::World.Assets.getStash().add(::new("scripts/items/supplies/wine_item"));
	}

	function getTileNextTo( _tile )
	{
		for (local i = 0; i < 6; ++i)
		{
			if (!_tile.hasNextTile(i))
				continue;

			local next = _tile.getNextTile(i);

			if (next.IsOccupied || next.Type == ::Const.World.TerrainType.Ocean || next.Type == ::Const.World.TerrainType.Shore)
				continue;

			return next;
		}

		return null;
	}

	function findTree()
	{
		foreach (location in ::World.EntityManager.getLocations())
		{
			if (location.getTypeID() == "location.fountain_of_youth")
				return location;
		}

		return null;
	}

	function spawnTree()
	{
		local forests = [::Const.World.TerrainType.Forest, ::Const.World.TerrainType.LeaveForest, ::Const.World.TerrainType.AutumnForest];
		local settlements = ::World.EntityManager.getSettlements();
		local navSettings = ::World.getNavigator().createSettings();
		navSettings.ActionPointCosts = ::Const.World.TerrainTypeNavCost_Flat;

		for (local tries = 0; tries < 5000; ++tries)
		{
			local x = ::Math.rand(5, ::Const.World.Settings.SizeX - 6);
			local y = ::Math.rand(5, ::Const.World.Settings.SizeY - 6);

			if (!::World.isValidTileSquare(x, y))
				continue;

			local tile = ::World.getTileSquare(x, y);

			if (tile.IsOccupied || forests.find(tile.Type) == null)
				continue;

			local next = this.getTileNextTo(tile);

			if (next == null)
				continue;

			local tooClose = false;

			foreach (settlement in settlements)
			{
				if (settlement.getTile().getDistanceTo(tile) < 5)
				{
					tooClose = true;
					break;
				}
			}

			if (tooClose)
				continue;

			if (settlements.len() != 0 && ::World.getNavigator().findPath(next, settlements[0].getTile(), navSettings, 0).isEmpty())
				continue;

			local tree = ::World.spawnLocation("scripts/entity/world/locations/legendary/fountain_of_youth_location", tile.Coords);

			if (tree != null)
			{
				tree.onSpawned();
				return tree;
			}
		}

		return null;
	}

	function onSpawnPlayer()
	{
		local tree = this.findTree();

		if (tree == null)
			tree = this.spawnTree();

		local start = tree != null ? this.getTileNextTo(tree.getTile()) : null;

		if (start == null)
		{
			foreach (settlement in ::World.EntityManager.getSettlements())
			{
				start = this.getTileNextTo(settlement.getTile());

				if (start != null)
					break;
			}
		}

		::World.State.m.Player = ::World.spawnEntity("scripts/entity/world/player_party", start.Coords.X, start.Coords.Y);

		if (tree != null)
			tree.setDiscovered(true);

		::World.getCamera().setPos(::World.State.m.Player.getPos());
		::Time.scheduleEvent(::TimeUnit.Real, 1000, function ( _tag )
		{
			::Music.setTrackList(::Const.Music.CivilianTracks, ::Const.Music.CrossFadeTime);
			::World.Events.fire("event.ssu_blade_scenario_intro");
		}, null);
	}

	function onCombatFinished()
	{
		foreach (bro in ::World.getPlayerRoster().getAll())
		{
			if (bro.getFlags().get("IsPlayerCharacter"))
				return true;
		}

		return false;
	}

	function hasRangedWeapon( _bro )
	{
		local items = _bro.getItems();

		foreach (slot in [::Const.ItemSlot.Mainhand, ::Const.ItemSlot.Offhand, ::Const.ItemSlot.Bag])
		{
			foreach (item in items.getAllItemsAtSlot(slot))
			{
				if (item != null && item != -1 && item.isItemType(::Const.Items.ItemType.RangedWeapon))
					return true;
			}
		}

		return false;
	}

	function onNewHour()
	{
		foreach (bro in ::World.getPlayerRoster().getAll())
		{
			if (this.hasRangedWeapon(bro))
				bro.worsenMood(1.0, ::SSU.Strings.ssu_blade_scenario.RangedMood);
		}
	}

	function canLearn( _bro, _flag )
	{
		return _bro.getFlags().getAsInt(_flag) < this.m.MaxLessons;
	}

	function teach( _bro, _attribute, _amount, _icon, _name )
	{
		_bro.getBaseProperties()[_attribute] += _amount;
		_bro.getSkills().update();

		local text = _amount < 0
			? ::SSU.text(::SSU.Strings.ssu_blade_scenario.Loses, _bro.getName(), ::Const.UI.Color.NegativeEventValue, -_amount, _name)
			: ::SSU.text(::SSU.Strings.ssu_blade_scenario.Gains, _bro.getName(), ::Const.UI.Color.PositiveEventValue, _amount, _name);

		return {
			id = 16,
			icon = _icon,
			text = text
		};
	}

	function makeOld( _bro )
	{
		// not the ones who came back from the tree
		if (!_bro.getSkills().hasSkill("trait.old") && !_bro.getFlags().get("IsRejuvinated"))
			_bro.getSkills().add(::new("scripts/skills/traits/old_trait"));
	}

	function onGenerateBro( _bro )
	{
		if (_bro.getBackground() == null)
			return;

		if (::SSU.Blade.isSwordmaster(_bro))
		{
			_bro.m.HiringCost = ::Math.floor(_bro.m.HiringCost * 0.5);
			this.makeOld(_bro);
		}
		else if (_bro.getBackground().isBackgroundType(::Const.BackgroundType.Combat))
		{
			_bro.m.HiringCost = ::Math.floor(_bro.m.HiringCost * 0.9);
		}

		_bro.getSkills().update();
	}

	function onHired( _bro )
	{
		if (::SSU.Blade.isSwordmaster(_bro) && _bro.getBackground().getID() != ::SSU.Blade.BackgroundID)
			this.makeOld(_bro);
	}

	function onUpdateHiringRoster( _roster )
	{
		this.addBroToRoster(_roster, ::Legends.Background.Swordmaster, 5);
		this.addBroToRoster(_roster, ::Legends.Background.LegendBladedancer, 5);
	}

	function isCombatBackground( _entry )
	{
		if (!(_entry in this.m.CombatBackgrounds))
		{
			local background = typeof _entry == "integer" ? ::Legends.Backgrounds.new(_entry) : ::new("scripts/skills/backgrounds/" + _entry);
			this.m.CombatBackgrounds[_entry] <- background.isBackgroundType(::Const.BackgroundType.Combat);
		}

		return this.m.CombatBackgrounds[_entry];
	}

	function onUpdateDraftList( _list )
	{
		local extra = [];

		foreach (entry in _list)
		{
			if (this.isCombatBackground(entry))
				extra.push(entry);
		}

		_list.extend(extra);
	}

	function limitWeaponTrees( _background )
	{
		local dynamic = _background.m.PerkTreeDynamic == null ? clone _background.m.PerkTreeDynamicBase : clone _background.m.PerkTreeDynamic;
		dynamic.Weapon <- [
			::Const.Perks.SwordTree,
			::Const.Perks.DaggerTree,
			::Const.Perks.CleaverTree
		];
		_background.m.PerkTreeDynamic = dynamic;
		_background.m.PerkTreeDynamicMins.Weapon = 3;
		_background.m.CustomPerkTree = null;
		_background.m.PerkTree = null;
		_background.m.PerkTreeMap = null;
		_background.buildPerkTree();
	}

	function onBuildPerkTree( _background )
	{
		if (!::SSU.Blade.isSwordmasterBackground(_background))
			return;

		if (_background.getID() != ::SSU.Blade.BackgroundID)
			this.limitWeaponTrees(_background);

		this.addScenarioPerk(_background, ::Const.Perks.PerkDefs.SsuBoxstep, 3, false);
		this.addScenarioPerk(_background, ::Const.Perks.PerkDefs.SsuZornhau, 3, false);
		this.addScenarioPerk(_background, ::Const.Perks.PerkDefs.SsuAblauffen, 3, false);
	}

});
