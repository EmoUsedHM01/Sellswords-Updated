::Mod_Sellswords.HooksMod.hook("scripts/skills/perks/perk_legend_barrage", function ( q ) {

	q.onTargetHit = @(__original) function( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		__original(_skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor);

		if (_skill == null || _bodyPart != ::Const.BodyPart.Head || ::Legends.S.isEntityNullOrDead(_targetEntity) || _targetEntity.isNonCombatant())
			return;

		if (!::Mod_Sellswords.Firearms.isSkill(_skill) || _skill.getID() == ::Legends.Actives.getID(::Legends.Active.FireHandgonne))
			return;

		this.grantEffect(::Legends.Effect.Shellshocked, "shellshocked", _targetEntity, this.getContainer().getActor());
	}

});
