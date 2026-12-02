::Mod_Sellswords.HooksMod.hook("scripts/scenarios/world/manhunters_scenario", function ( q ) {

	q.create = @(__original) function()
	{
		__original();
		this.m.RosterTierMax = this.Const.Roster.getTierForSize(27);
		this.m.Description = ::Mod_Sellswords.Strings.manhunters_scenario.Description;
	}

	q.onUnlockPerk = @(__original) function( _bro, _perkID )
	{
		if (_bro.getLevel() == 8 && _bro.getBackground().getID() == "background.slave" && _perkID == "perk.student")
		{
			_bro.setPerkPoints(_bro.getPerkPoints() + 1);
		}
	}

	q.onUpdateLevel = @(__original) function( _bro )
	{
		if (_bro.getLevel() == 8 && _bro.getBackground().getID() == "background.slave" && _bro.getSkills().hasSkill("perk.student"))
		{
			_bro.setPerkPoints(_bro.getPerkPoints() + 1);
		}
	}

	q.onGetBackgroundTooltip = @(__original) function( _background, _tooltip )
	{
		__original(_background, _tooltip);

		foreach( line in _tooltip )
		{
			if (("text" in line) && line.text == "Limited to character level 7")
				line.text = ::Mod_Sellswords.Strings.manhunters_scenario.Tooltip5;
		}
	}
});
