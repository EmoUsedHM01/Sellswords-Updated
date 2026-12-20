::SSU.HooksMod.hook("scripts/skills/legend_commander_abstract_effect", function ( q ) {

	q.removeFromAll = @(__original) function()
	{
		local actor = this.getContainer().getActor();

		if (this.getCommander() != actor)
			return;

		local id = this.m.ID;
		local commander = this.getCommander();

		foreach (ally in ::SSU.HookHelper.getAllies(actor))
		{
			local effect = ally.getSkills().getSkillByID(id);

			if (effect != null && effect.getCommander() == commander)
				ally.getSkills().removeByID(id);
		}

		this.getContainer().removeByID(id);
	}

});
