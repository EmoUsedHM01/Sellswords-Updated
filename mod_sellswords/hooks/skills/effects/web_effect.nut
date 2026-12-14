::Mod_Sellswords.HooksMod.hook("scripts/skills/effects/web_effect", function ( q ) {

	q.onAdded = @(__original) function()
	{
		__original();
		::Mod_Sellswords.dodgeRooting(this);
	}

});
