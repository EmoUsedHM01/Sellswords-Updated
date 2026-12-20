::SSU.HooksMod.hook("scripts/ambitions/ambitions/ranged_mastery_ambition", function ( q ) {

	q.create = @(__original) function()
	{
		__original();
		this.m.ButtonText = ::SSU.Strings.ranged_mastery_ambition.ButtonText;
		this.m.UIText = ::SSU.Strings.ranged_mastery_ambition.UIText;
		this.m.TooltipText = ::SSU.Strings.ranged_mastery_ambition.TooltipText;
	}

	q.getBrosWithMastery = @(__original) function()
	{
		local count = 0;

		foreach (bro in ::World.getPlayerRoster().getAll())
		{
			local p = bro.getCurrentProperties();

			if (p.IsSpecializedInBows || p.IsSpecializedInCrossbows || p.IsSpecializedInSlings || p.IsSpecializedInFirearms)
				++count;
		}

		return count;
	}

});
