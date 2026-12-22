this.perk_ssu_zornhau <- this.inherit("scripts/skills/skill", {
	m = {
		ActionPointCost = 2,
		DamageMult = 2.0
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuZornhau);
		this.m.Order = ::Const.SkillOrder.VeryLast;
	}

	function isSingleTargetAttack( _skill )
	{
		return _skill != null && _skill.isAttack() && !_skill.isRanged() && !_skill.isAOE();
	}

	function onAfterUpdate( _properties )
	{
		if (!::SSU.Blade.isHoldingBlade(this.getContainer().getActor()))
			return;

		foreach (skill in this.getContainer().getAllSkillsOfType(::Const.SkillType.Active))
		{
			if (this.isSingleTargetAttack(skill))
				skill.m.ActionPointCost += this.m.ActionPointCost;
		}
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		local actor = this.getContainer().getActor();

		if (this.isSingleTargetAttack(_skill) && actor.isPlacedOnMap() && ::SSU.Blade.isHoldingBlade(actor) && ::Tactical.TurnSequenceBar.isActiveEntity(actor))
			_properties.DamageTotalMult *= this.m.DamageMult;
	}

});
