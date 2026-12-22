::SSU.HooksMod.hook("scripts/scenarios/world/militia_scenario", function ( q ) {

	q.create = @(__original) function()
	{
		__original();
		this.m.Description = ::SSU.Strings.militia_scenario.Description;
	}

	q.onSpawnAssets = @(__original) function()
	{
		__original();

		local roster = this.World.getPlayerRoster();
		local bros = roster.getAll();

		foreach (bro in bros)
		{
			local items = bro.getItems();
			items.unequip(items.getItemAtSlot(this.Const.ItemSlot.Accessory));
			items.equip(this.new("scripts/items/accessory/ssu_militia_armband_item"));
		}
	}

	q.equipAdditional = @(__original) function (_brothers)
	{
		foreach (bro in _brothers)
		{
			::Legends.Traits.grant(bro, ::Legends.Trait.LegendHateNobles);
		}
	}

	q.onBuildPerkTree = @(__original) function( _background )
	{
	}

	q.onHiredByScenario = @(__original) function( _bro )
	{
		__original(_bro);

		if (!::Legends.Traits.has(_bro, ::Legends.Trait.LegendHateNobles))
			::Legends.Traits.grant(_bro, ::Legends.Trait.LegendHateNobles);
	}

	q.onNewDay = @(__original) function()
	{
	}

	q.onUpdateHiringRoster = @(__original) function( _roster )
	{
		__original(_roster);

		foreach (bro in _roster.getAll())
		{
			if (bro.getFlags().has("SsuMilitiaDiscount"))
				continue;

			bro.getFlags().add("SsuMilitiaDiscount");
			bro.m.HiringCost = ::Math.floor(bro.m.HiringCost * 0.5);
		}
	}

});