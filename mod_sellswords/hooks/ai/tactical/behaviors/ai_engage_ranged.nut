::Mod_Sellswords.HooksMod.hook("scripts/ai/tactical/behaviors/ai_engage_ranged", function ( q ) {

	// lets gunners close to the range of whichever attack their ammo gives them
	q.m.PossibleSkills.extend([
		"actives.ssu_fire_shot",
		"actives.ssu_fire_shell",
		::Legends.Actives.getID(::Legends.Active.LegendLineThemUp)
	]);
});
