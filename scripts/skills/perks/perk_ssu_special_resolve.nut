this.perk_ssu_special_resolve <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuSpecialResolve);
	}
	
	function onUpdate( _properties )
	{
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

});
