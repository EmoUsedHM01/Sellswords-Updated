::Mod_Sellswords.HooksMod.hook("scripts/skills/effects/rooted_effect", function ( q ) {

	q.onAdded = @(__original) function()
	{
		__original();
		::Mod_Sellswords.dodgeRooting(this);
	}

});
