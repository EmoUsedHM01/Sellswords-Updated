::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/hook", function ( q ) {

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		if (this.getContainer().hasSkill("perk.ssu_grandslam"))
			this.m.ActionPointCost += 1;

		if (this.getContainer().hasSkill("perk.ssu_retrofithooks"))
			this.m.FatigueCostMult *= 0.8;
	}

	q.onAnySkillUsed = @(__original) function( _skill, _targetEntity, _properties )
	{
		__original(_skill, _targetEntity, _properties);

		if (_skill == this && this.getContainer().hasSkill("perk.ssu_retrofithooks"))
		{
			_properties.MeleeSkill += 10;
			this.m.HitChanceBonus += 10;
		}
	}

});