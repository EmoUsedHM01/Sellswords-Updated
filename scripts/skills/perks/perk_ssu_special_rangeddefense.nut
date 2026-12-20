this.perk_ssu_special_rangeddefense <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuSpecialRangeddefense);
	}
	
	function onUpdate( _properties )
	{
		_properties.AggroMult *= 2;
	}	

});
