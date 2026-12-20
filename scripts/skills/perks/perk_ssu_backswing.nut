this.perk_ssu_backswing <- this.inherit("scripts/skills/skill", {
	m = {
		IsSpent = false,
		IsInforce = false
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuBackswing);
		this.m.Type = this.Const.SkillType.Perk | this.Const.SkillType.StatusEffect;
	}
	
	function onTargetMissed( _skill, _targetEntity )
	{
		if (_targetEntity == null)
			return;

		if (!_targetEntity.isAttackable())
			return;
			
		if (_skill.m.ActionPointCost >= 2 && !this.m.IsSpent)
		{
			local actor = this.getContainer().getActor();
			actor.setActionPoints(this.Math.min(actor.getActionPointsMax(), actor.getActionPoints() + 3));
			actor.setDirty(true);
			local tile = actor.getTile();
			this.m.IsInforce = true;			
			this.m.IsSpent = true;			
		}
	}
	
	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (this.m.IsInforce && _skill.isAttack())
		{
			_properties.DamageTotalMult *= 0.85;
			_properties.MeleeSkill *= 0.85;
			_properties.RangedSkill *= 0.85;
		}
	}

	function onTargetHit ( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		if (_skill.isAttack() && this.m.IsInforce)
		{
			this.m.IsInforce = false;
		}
	}

	function onTurnStart()
	{
		this.m.IsSpent = false;
	}	

});
