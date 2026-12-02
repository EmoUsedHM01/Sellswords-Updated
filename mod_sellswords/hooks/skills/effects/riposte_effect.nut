::Mod_Sellswords.HooksMod.hook("scripts/skills/effects/riposte_effect", function ( q ) {
	
	q.onAdded <- function()
	{
		local actor = this.getContainer().getActor();
		if (!actor.isPlacedOnMap() || ("State" in this.Tactical) && this.Tactical.State.isBattleEnded())
		{
			this.removeSelf();
			return;
		}
	}
	
	q.onAnySkillUsed = @(__original) function( _skill, _targetEntity, _properties )
	{
		__original(_skill, _targetEntity, _properties);
		local active = this.Tactical.TurnSequenceBar.getActiveEntity();

		if ((active == null || active.getID() != this.getContainer().getActor().getID()) && ::Legends.Perks.has(this, ::Legends.Perk.SsuGrandslam))
			_properties.MeleeSkill -= 15;
	}
});
