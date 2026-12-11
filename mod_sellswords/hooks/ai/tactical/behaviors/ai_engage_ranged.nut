::Mod_Sellswords.HooksMod.hook("scripts/ai/tactical/behaviors/ai_engage_ranged", function ( q ) {

	// lets gunners close to the range of whichever attack their ammo gives them
	q.m.PossibleSkills.extend([
		"actives.ssu_fire_shot",
		"actives.ssu_fire_shell",
		::Legends.Actives.getID(::Legends.Active.LegendLineThemUp)
	]);

	q.ssuHasShot <- function( _entity )
	{
		local gun = _entity.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand);

		if (!::Mod_Sellswords.Firearms.isFirearm(gun))
			return false;

		foreach (id in ["actives.ssu_fire_shot", "actives.ssu_rapid_shots", ::Legends.Actives.getID(::Legends.Active.LegendLineThemUp)])
		{
			local skill = _entity.getSkills().getSkillByID(id);

			if (skill == null || skill.isHidden() || !skill.isUsable() || !skill.isAffordable())
				continue;

			foreach (opponent in this.getAgent().getKnownOpponents())
			{
				if (!::Legends.S.isEntityNullOrDead(opponent.Actor) && opponent.Actor.isPlacedOnMap() && skill.isUsableOn(opponent.Actor.getTile()))
					return true;
			}
		}

		return false;
	}

	q.onEvaluate = @(__original) function( _entity )
	{
		if (this.ssuHasShot(_entity))
			return ::Const.AI.Behavior.Score.Zero;

		local thread = __original(_entity);
		local score = resume thread;

		while (score == null)
		{
			yield null;
			score = resume thread;
		}

		return score;
	}

});
