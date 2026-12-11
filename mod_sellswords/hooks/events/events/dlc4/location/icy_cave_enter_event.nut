::Mod_Sellswords.HooksMod.hook("scripts/events/events/dlc4/location/icy_cave_enter_event", function ( q ) {

	q.ssuHasPiece <- function( _item, _id )
	{
		if (_item == null)
			return false;

		if (_item.getID() == _id)
			return true;

		if (!("Upgrades" in _item.m))
			return false;

		foreach (upgrade in _item.m.Upgrades)
		{
			if (upgrade != null && upgrade.getID() == _id)
				return true;
		}

		return false;
	}

	q.ssuFindBearer <- function()
	{
		local reserve = null;

		foreach (bro in this.World.getPlayerRoster().getAll())
		{
			local items = bro.getItems();

			if (!this.ssuHasPiece(items.getItemAtSlot(this.Const.ItemSlot.Body), "armor.body.legend_ijirok_armor") || !this.ssuHasPiece(items.getItemAtSlot(this.Const.ItemSlot.Head), "armor.head.legend_ijirok_helmet"))
				continue;

			if (!bro.isInReserves())
				return bro;

			if (reserve == null)
				reserve = bro;
		}

		return reserve;
	}

	q.create = @(__original) function()
	{
		__original();
		local strings = ::Mod_Sellswords.Strings.icy_cave_enter_event;
		local leave = {
			Text = strings.Leave,
			function getResult( _event )
			{
				if (this.World.State.getLastLocation() != null)
					this.World.State.getLastLocation().setVisited(false);

				return 0;
			}

		};
		this.m.Screens.push({
			ID = "SsuSilent",
			Text = strings.Silent,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				leave
			],
			function start( _event )
			{
				_event.m.Title = strings.Title;
			}

		});
		this.m.Screens.push({
			ID = "SsuReturn",
			Text = strings.Return,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = strings.Fight,
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
							this.World.State.getLastLocation().setVisited(false);

						local properties = this.World.State.getLocalCombatProperties(this.World.State.getPlayer().getPos());
						properties.Music = this.Const.Music.BeastsTracks;
						properties.Entities = [];
						properties.Entities.push({
							ID = this.Const.EntityType.BarbarianMadman,
							Variant = 0,
							Row = 0,
							Script = "scripts/entity/tactical/humans/ssu_barbarian_madman_frozen",
							Faction = this.Const.Faction.Enemy
						});
						properties.Players.push(_event.m.Champion);
						properties.IsUsingSetPlayers = true;
						properties.IsFleeingProhibited = true;
						properties.IsAttackingLocation = true;
						properties.BeforeDeploymentCallback = function ()
						{
							local size = this.Tactical.getMapSize();

							for (local x = 0; x < size.X; ++x)
							{
								for (local y = 0; y < size.Y; ++y)
								{
									local tile = this.Tactical.getTileSquare(x, y);
									tile.Level = this.Math.min(1, tile.Level);
								}
							}
						};
						_event.registerToShowAfterCombat("SsuVictory", "SsuDefeat");
						this.World.State.startScriptedCombat(properties, false, false, false);
						return 0;
					}

				},
				leave
			],
			function start( _event )
			{
				_event.m.Title = strings.Title;

				if (_event.m.Champion == null)
					_event.m.Champion = _event.ssuFindBearer();

				this.Characters.push(_event.m.Champion.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "SsuVictory",
			Text = strings.Victory,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = strings.VictoryOption,
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Title = strings.TitleAfter;
				this.World.Flags.set("SsuIceCaveAxe", true);

				if (this.World.State.getLastLocation() != null)
					this.World.State.getLastLocation().setVisited(true);

				this.Characters.push(_event.m.Champion.getImagePath());
				this.World.Assets.getStash().makeEmptySlots(1);
				local item = this.new("scripts/items/weapons/special/ssu_legendary_axe");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = ::Mod_Sellswords.text(strings.Gain, item.getName())
				});
			}

		});
		this.m.Screens.push({
			ID = "SsuDefeat",
			Text = strings.Defeat,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = strings.DefeatOption,
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Title = strings.TitleAfter;

				if (this.World.State.getLastLocation() != null)
					this.World.State.getLastLocation().setVisited(false);

				if (_event.ssuFindBearer() != null)
					return;

				this.World.Assets.getStash().makeEmptySlots(2);
				local items = [
					::Legends.Items.pickHelmet([
						[1, ::Legends.Helmet.Legendary.legend_ijirok_helmet]
					]),
					::Legends.Items.pickArmor([
						[1, ::Legends.Armor.Legendary.legend_ijirok_armor]
					])
				];

				foreach (item in items)
				{
					this.World.Assets.getStash().add(item);
					this.List.push({
						id = 10,
						icon = "ui/items/" + item.getIcon(),
						text = ::Mod_Sellswords.text(strings.Gain, item.getName())
					});
				}
			}

		});
	}

	q.onDetermineStartScreen = @(__original) function()
	{
		if (!this.World.Flags.get("SsuIceCaveReturn") || this.World.Flags.get("SsuIceCaveAxe"))
			return __original();

		this.m.Champion = this.ssuFindBearer();
		return this.m.Champion != null ? "SsuReturn" : "SsuSilent";
	}

});
