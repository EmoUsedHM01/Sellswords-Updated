::SSU.HooksMod.hook("scripts/skills/effects/legend_dual_wielding_effect", function ( q ) {

	q.create = @(__original) function()
	{
		__original();

		// the skills of the united Bloodfang Twinblades already use both blades, so they get no follow-up attack and no off hand penalty
		this.m.ExcludedSkills.extend([
			"actives.ssu_bone_cleaver_slash",
			"actives.ssu_bone_cleaver_flurry",
			"actives.ssu_bone_cleaver_swing"
		]);
	}

	q.getWeaponWeight = @(__original) function( _actor, _weapon )
	{
		local weight = __original(_actor, _weapon);

		if (!::Legends.Traits.has(_actor, ::Legends.Trait.Huge))
			return weight;

		return ::Legends.Traits.has(_actor, ::Legends.Trait.Strong) ? 0 : ::Math.max(0, weight - 3);
	}

	q.onAnySkillExecuted = @(__original) function( _skill, _targetTile, _targetEntity, _forFree )
	{
		::SSU.DualWield.MatchSkillID = _skill.getID();
		__original(_skill, _targetTile, _targetEntity, _forFree);
		::SSU.DualWield.MatchSkillID = null;
	}

});
