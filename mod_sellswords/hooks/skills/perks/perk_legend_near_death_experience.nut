::SSU.HooksMod.hook("scripts/skills/perks/perk_legend_near_death_experience", function ( q ) {

	q.m.ChaosEffects <- [
		"effects.debilitated",
		"effects.bleeding",
		"effects.staggered",
		"effects.goblin_poison",
		"effects.legend_zombie_poison",
		"effects.spider_poison",
		"effects.dazed"
	];

	q.getChaosBonuses <- function()
	{
		local actor = this.getContainer().getActor();
		local skills = actor.getSkills();
		local ret = {
			Injuries = skills.query(this.Const.SkillType.TemporaryInjury).len() + skills.query(this.Const.SkillType.PermanentInjury).len(),
			Effects = skills.getSkillsByFunction((@(_skill) this.m.ChaosEffects.find(_skill.getID()) != null).bindenv(this)).len(),
			Hitpoints = this.Math.floor(3.334 * (1 - actor.getHitpointsPct())),
			Fatigue = actor.getFatigueMax() > 0 ? this.Math.floor(3.334 * actor.getFatigue() / actor.getFatigueMax()) : 0
		};
		ret.IsAll <- ret.Injuries >= 1 && ret.Effects >= 1 && ret.Hitpoints >= 1 && ret.Fatigue >= 1;
		ret.IsAny <- ret.Injuries >= 1 || ret.Effects >= 1 || ret.Hitpoints >= 1 || ret.Fatigue >= 1;
		return ret;
	}

	q.isHidden = @(__original) function()
	{
		return __original() && !this.getChaosBonuses().IsAny;
	}

	q.getTooltip = @(__original) function()
	{
		local tooltip = __original();
		local bonus = this.getChaosBonuses();
		local strings = ::SSU.Strings.perk_legend_near_death_experience;

		if (bonus.Effects > 0)
			tooltip.push({ id = 10, type = "text", icon = "ui/icons/melee_skill.png", text = ::SSU.text(strings.Tooltip1, 5 * bonus.Effects) });

		if (bonus.Injuries > 0)
			tooltip.push({ id = 10, type = "text", icon = "ui/icons/melee_defense.png", text = ::SSU.text(strings.Tooltip2, 5 * bonus.Injuries) });

		if (bonus.Hitpoints > 0)
			tooltip.push({ id = 10, type = "text", icon = "ui/icons/bravery.png", text = ::SSU.text(strings.Tooltip3, 5 * bonus.Hitpoints) });

		if (bonus.Fatigue > 0)
			tooltip.push({ id = 10, type = "text", icon = "ui/icons/initiative.png", text = ::SSU.text(strings.Tooltip4, 5 * bonus.Fatigue) });

		if (bonus.IsAll)
		{
			tooltip.push({ id = 10, type = "text", icon = "ui/icons/regular_damage.png", text = ::SSU.text(strings.Tooltip5, 15) });
			tooltip.push({ id = 10, type = "text", icon = "ui/icons/sturdiness.png", text = ::SSU.text(strings.Tooltip6, 15) });
		}

		return tooltip;
	}

	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		local bonus = this.getChaosBonuses();
		_properties.MeleeSkill += 5 * bonus.Effects;
		_properties.MeleeDefense += 5 * bonus.Injuries;
		_properties.Bravery += 5 * bonus.Hitpoints;
		_properties.Initiative += 5 * bonus.Fatigue;

		if (bonus.IsAll)
		{
			_properties.DamageReceivedTotalMult *= 0.85;
			_properties.DamageTotalMult *= 1.15;
		}
	}

});
