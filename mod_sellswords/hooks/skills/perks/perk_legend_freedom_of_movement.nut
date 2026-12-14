::Mod_Sellswords.HooksMod.hook("scripts/skills/perks/perk_legend_freedom_of_movement", function ( q ) {

	q.create = @(__original) function()
	{
		__original();

		local attacks = [
			::Legends.Actives.getID(::Legends.Active.Lunge),
			::Legends.Actives.getID(::Legends.Active.LegendStrafingRun),
			::Legends.Actives.getID(::Legends.Active.LegendIntoTheFray)
		];
		this.m.Skills = this.m.Skills.filter(@(_, _id) attacks.find(_id) == null);
	}

});
