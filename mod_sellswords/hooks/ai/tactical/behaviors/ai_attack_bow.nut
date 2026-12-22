::SSU.HooksMod.hook("scripts/ai/tactical/behaviors/ai_attack_bow", function ( q ) {

	q.m.PossibleSkills.push("actives.ssu_shoot_bolas");
	q.m.PossibleSkills.push("actives.ssu_afarit_stone");
	q.m.PossibleSkills.push("actives.legend_piercing_bolt");	
});
