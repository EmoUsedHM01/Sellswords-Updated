this.perk_ssu_guardian <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuGuardian);
	}

	function isInEffect()
	{
		local actor = this.getContainer().getActor();	
		if (!actor.isArmedWithShield())
		{
			return false;
		}

		return true;
	}
	
});
