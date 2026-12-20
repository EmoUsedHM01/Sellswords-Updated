::SSU.HooksMod.hook("scripts/skills/effects/rooted_effect", function ( q ) {

	q.onAdded = @(__original) function()
	{
		__original();
		::SSU.dodgeRooting(this);
	}

});
