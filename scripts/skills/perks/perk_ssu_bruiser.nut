this.perk_ssu_bruiser <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuBruiser);
	}	

	function onUpdate( _properties )
	{

		local weapon = this.getContainer().getActor().getMainhandItem();
		if (weapon != null)		
		{
			_properties.DamageArmorMult += 0.005 * this.Math.min(100, weapon.m.RegularDamageMax);
			_properties.FatigueDealtPerHitMult += 0.03 * this.Math.min(100, weapon.m.RegularDamageMax);
		}
	}
});

