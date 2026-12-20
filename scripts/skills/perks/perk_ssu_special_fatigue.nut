this.perk_ssu_special_fatigue <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuSpecialFatigue);
	}
	
	function onAdded()
	{
		if (!this.m.Container.hasSkill("actives.ssu_stamina"))
		{
			this.m.Container.add(this.new("scripts/skills/actives/ssu_stamina_skill"));
		}
		if (!this.m.Container.hasSkill("actives.recover"))
		{
			this.m.Container.add(this.new("scripts/skills/actives/recover_skill"));
		}		
	}

	function onRemoved()
	{
		this.m.Container.removeByID("actives.ssu_stamina");
		this.m.Container.removeByID("actives.recover");		
	}

	function onUpdate( _properties )
	{
		_properties.AggroMult *= 1.2;
	}	

});
