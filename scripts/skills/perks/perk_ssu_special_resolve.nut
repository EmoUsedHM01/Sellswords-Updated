this.perk_ssu_special_resolve <- this.inherit("scripts/skills/skill", {
	m = {
		IsAISet = false
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuSpecialResolve);
	}
	
	function onTurnEnd()
	{
		local actor = this.getContainer().getActor();

		if (actor.getMoraleState() >= ::Const.MoraleState.Confident || ::Math.rand(1, 100) > actor.getCurrentProperties().getBravery() / 2)
			return;

		if (!actor.isHiddenToPlayer() && actor.getTile().IsVisibleForPlayer)
			::Tactical.EventLog.log(::SSU.text(::SSU.Strings.perk_ssu_special_resolve.Log, ::Const.UI.getColorizedEntityName(actor), this.getName()));

		actor.setMoraleState(actor.getMoraleState() + 1);
	}

	function onUpdate( _properties )
	{
		this.setAggressiveAI();

		if (this.getContainer().getActor().getMoraleState() == this.Const.MoraleState.Wavering)
		{
			_properties.Bravery *= 1.22;
			_properties.RangedSkill *= 1.22;
			_properties.MeleeSkill *= 1.22;
			_properties.MeleeDefense *= 1.22;
			_properties.RangedDefense *= 1.22;			
		}

		if (this.getContainer().getActor().getMoraleState() == this.Const.MoraleState.Breaking)
		{
			_properties.Bravery *= 1.38;
			_properties.RangedSkill *= 1.38;
			_properties.MeleeSkill *= 1.38;
			_properties.MeleeDefense *= 1.38;
			_properties.RangedDefense *= 1.38;			
		}
		
		if (this.getContainer().getActor().getMoraleState() == this.Const.MoraleState.Fleeing)
		{
			_properties.Bravery *= 1.57;
			_properties.RangedSkill *= 1.57;
			_properties.MeleeSkill *= 1.57;
			_properties.MeleeDefense *= 1.57;
			_properties.RangedDefense *= 1.57;			
		}
	}

	// enemies with this perk never retreat and push into melee, the player's own men keep their retreat
	function setAggressiveAI()
	{
		local actor = this.getContainer().getActor();

		if (this.m.IsAISet || ::isKindOf(actor, "player") || actor.getAIAgent() == null)
			return;

		this.m.IsAISet = true;
		local mult = actor.getAIAgent().getProperties().BehaviorMult;
		mult[::Const.AI.Behavior.ID.Retreat] = 0.0;
		mult[::Const.AI.Behavior.ID.EngageMelee] *= 5.0;
	}

});
