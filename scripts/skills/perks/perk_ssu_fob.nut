this.perk_ssu_fob <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuFob);
	}

	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		if (_damageInflictedHitpoints < 10)
			return;

		local actor = this.getContainer().getActor();
		if (!_targetEntity.isAlive() || _targetEntity.isDying() || _targetEntity.isAlliedWith(actor))
			return;

		if (_targetEntity.getCurrentProperties().IsImmuneToBleeding)
			return;

		if (!_skill.isAttack() || !_skill.getDamageType().contains(this.Const.Damage.DamageType.Piercing))
			return;

		local effect = this.new("scripts/skills/effects/ssu_fob_effect");
		_targetEntity.getSkills().add(effect);

		if (_damageInflictedHitpoints >= 30)
		{
			_targetEntity.getSkills().add(effect);
			local bleed = this.new("scripts/skills/effects/bleeding_effect");
			bleed.setDamage(10);
			bleed.m.bleed_type = 1;
			_targetEntity.getSkills().add(bleed);
		}
	}

});