::Mod_Sellswords.HooksMod.hook("scripts/ai/tactical/behaviors/ai_attack_handgonne", function ( q ) {

	q.m.PossibleSkills.extend([
		"actives.ssu_fire_shot",
		"actives.ssu_fire_shell",
		::Legends.Actives.getID(::Legends.Active.LegendLineThemUp)
	]);
});
