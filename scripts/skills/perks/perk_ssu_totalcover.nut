this.perk_ssu_totalcover <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuTotalcover);
	}

	function isInEffect()
	{
		return this.getContainer().getActor().isArmedWithShield();
	}

	function getSharedBlock()
	{
		local actor = this.getContainer().getActor();
		local properties = actor.getCurrentProperties();
		local bolstered = actor.getSkills().getSkillByID("effects.ssu_bolstered");
		local received = bolstered != null ? bolstered.m.BlockBonus : 0;
		return this.Math.floor(this.Math.max(0, properties.Block - received) * properties.BlockMult * 0.5);
	}

});
