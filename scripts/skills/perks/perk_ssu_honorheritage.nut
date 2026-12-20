this.perk_ssu_honorheritage <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuHonorheritage);
		this.m.Description = ::SSU.Strings.perk_ssu_honorheritage.Description;
	}

	function onTurnEnd()
	{
		if (this.Math.rand(1, 100) < 65)
			return;

		if (this.getContainer().getActor().getMoraleState() == 4)
			return;

		if (!this.getContainer().getActor().isHiddenToPlayer() && this.getContainer().getActor().getTile().IsVisibleForPlayer)
			this.Tactical.EventLog.log(::SSU.text(::SSU.Strings.perk_ssu_honorheritage.Log, this.Const.UI.getColorizedEntityName(getContainer().getActor())));

		this.getContainer().getActor().setMoraleState(this.Math.min(4, this.getContainer().getActor().getMoraleState() + 1));		
	}

	function onUpdate( _properties )
	{
		this.getContainer().getActor().getAIAgent().getProperties().BehaviorMult[this.Const.AI.Behavior.ID.Retreat] = 0.0;	
		this.getContainer().getActor().getAIAgent().getProperties().BehaviorMult[this.Const.AI.Behavior.ID.EngageMelee] *= 5.0;			
	}	

});