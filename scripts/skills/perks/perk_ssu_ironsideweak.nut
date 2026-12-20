this.perk_ssu_ironsideweak <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuIronsideweak);
		this.m.Icon = "skills/passive_03.png";
		this.m.Type = this.Const.SkillType.Perk | this.Const.SkillType.StatusEffect;
	}

	function getDescription()
	{
		local bonus = this.getBonus();
		return ::SSU.text(::SSU.Strings.perk_ssu_ironsideweak.Text, bonus);
	}
	
	function getBonus()
	{
		if (!this.getContainer().getActor().isPlacedOnMap())
		{
			return 0;
		}
		
		local actor = this.getContainer().getActor();
		return this.Math.min(20, (::Tactical.Entities.getHostileActors(actor.getFaction(), actor.getTile(), 1, true).len() - 1) * 5);
	}	

	function onUpdate( _properties )
	{
		this.m.IsHidden = this.getBonus() == 0;
	}

	function onBeforeDamageReceived( _attacker, _skill, _hitInfo, _properties )
	{
		_properties.DamageReceivedTotalMult -= 0.01 * this.getBonus();
	}

});
