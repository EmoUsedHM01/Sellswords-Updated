::Mod_Sellswords.HooksMod.hook("scripts/skills/effects/debilitating_attack_effect", function ( q ) {

	q.m.AttacksLeft <- 0;
	q.m.SpecialAttacksLeft <- 3;
	q.m.Frame <- 0;

	q.create = @(__original) function()
	{
		__original();
		this.m.Description = ::Mod_Sellswords.Strings.debilitating_attack_effect.Description;
	}

	q.onAdded <- function()
	{
		if (this.m.AttacksLeft == 0)
			++this.m.AttacksLeft;
	}

	q.onTargetHit = @(__original) function( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		__original(_skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor);

		if (this.m.AttacksLeft == 1)
			--this.m.AttacksLeft;
	}

	q.removeEffectAfterAllTargetsHit = @(__original) function( _skill )
	{
		if (this.Time.getFrame() == this.m.Frame)
			return;

		this.m.Frame = this.Time.getFrame();

		if (--this.m.SpecialAttacksLeft <= 0)
			__original(_skill);
	}

	q.onTurnEnd <- function()
	{
		if (this.m.AttacksLeft <= 0 || this.m.SpecialAttacksLeft <= 0)
			this.removeSelf();
	}
});
