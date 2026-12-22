::SSU.HooksMod.hook("scripts/skills/effects/legend_knockback_prepared_effect", function ( q ) {

	q.onTargetHit = @(__original) function( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		--this.m.AttacksLeft;
		if (this.m.AttacksLeft <= 0)
		{
			this.removeSelf();
		}

		if (!_targetEntity.isAlive())
		{
			return;
		}

		// refresh the effects
		::Legends.Effects.remove(_targetEntity, ::Legends.Effect.LegendBaffled);
		::Legends.Effects.remove(_targetEntity, ::Legends.Effect.SsuSmackdown);

		::Legends.Effects.grant(_targetEntity, ::Legends.Effect.LegendBaffled);
		::Legends.Effects.grant(_targetEntity, ::Legends.Effect.SsuSmackdown);
	}

});