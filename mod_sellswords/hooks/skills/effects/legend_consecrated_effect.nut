::SSU.HooksMod.hook("scripts/skills/effects/legend_consecrated_effect", function ( q ) {

	q.m.IsSsuBled <- false;

	q.isSsuUndead <- function()
	{
		local actor = this.getContainer().getActor();
		return actor.getFlags().has("undead") && !::Legends.Traits.has(actor, ::Legends.Trait.RacialGhost);
	}

	q.isSsuSkeleton <- function()
	{
		local flags = this.getContainer().getActor().getFlags();
		return this.isSsuUndead() && !flags.has("zombie_minion") && !flags.has("ghoul") && !flags.has("vampire");
	}

	q.onSsuHolyFlame <- function()
	{
		local actor = this.getContainer().getActor();
		this.m.TurnsLeft = ::Math.max(3, 2 + actor.getCurrentProperties().NegativeStatusEffectDuration);

		if (!this.isSsuUndead())
			return;

		::Tactical.TurnSequenceBar.pushEntityBack(actor.getID());

		if (this.m.IsSsuBled || !actor.getFlags().has("zombie_minion"))
			return;

		this.m.IsSsuBled = true;
		local bleed = ::new("scripts/skills/effects/bleeding_effect");
		bleed.setDamage(10);
		bleed.m.bleed_type = 3;
		actor.getSkills().add(bleed);
	}

	q.onAdded = @(__original) function()
	{
		__original();
		local scaled = ::Math.floor(this.getContainer().getActor().getHitpointsMax() * 0.1);
		this.m.DamageMin = ::Math.max(this.m.DamageMin, scaled);
		this.m.DamageMax = ::Math.max(this.m.DamageMax, scaled);
	}

	q.getTooltip = @(__original) function()
	{
		local ret = __original();

		if (this.isSsuSkeleton())
		{
			ret.push({
				id = 13,
				type = "text",
				icon = "ui/icons/action_points.png",
				text = ::SSU.Strings.legend_consecrated_effect.Tooltip
			});
		}

		return ret;
	}

	q.onTurnEnd = @(__original) function()
	{
		if (this.m.TurnsLeft > 0)
			--this.m.TurnsLeft;

		__original();
	}

	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		if (!this.isGarbage() && this.isSsuSkeleton())
			_properties.ActionPoints -= 1;
	}

});
