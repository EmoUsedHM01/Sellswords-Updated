this.perk_ssu_special_meleedefense <- this.inherit("scripts/skills/skill", {
	m = {
		BlockFromDefense = 0.1
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuSpecialMeleedefense);
	}

	function isInEffect()
	{
		return this.getContainer().getActor().isArmedWithShield();
	}

	function onAfterUpdate( _properties )
	{
		if (this.isInEffect())
			_properties.Block += ::Math.max(0, ::Math.floor(_properties.getMeleeDefense() * this.m.BlockFromDefense));
	}

	function getSharedBlock()
	{
		local actor = this.getContainer().getActor();
		local properties = actor.getCurrentProperties();
		local bolstered = ::Legends.Effects.get(actor, ::Legends.Effect.SsuBolstered);
		local received = bolstered != null ? bolstered.m.BlockBonus : 0;
		return this.Math.floor(this.Math.max(0, properties.Block - received) * properties.BlockMult * 0.5);
	}

});
