::SSU.HooksMod.hook("scripts/skills/effects/adrenaline_effect", function ( q ) {	

	q.onTurnStart = @(__original) function()
	{
		__original();

		if (this.m.TurnsLeft <= 0 && this.getContainer().hasSkill("perk.ssu_irresistibleimpulse"))
			::Legends.Effects.grant(this, ::Legends.Effect.SsuAdrenalineConsequential);
	}
	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		if (this.m.TurnsLeft != 0 && this.getContainer().hasSkill("perk.ssu_irresistibleimpulse"))
			_properties.FatigueRecoveryRate += 6;
	}	
});
