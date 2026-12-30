this.ssu_higgarian_weapon_effect <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "effects.ssu_higgarian_weapon";
		this.m.Name = " ";
		this.m.Description = " ";
		this.m.Icon = "";
		this.m.Type = this.Const.SkillType.Special | this.Const.SkillType.StatusEffect;
		this.m.Order = this.Const.SkillOrder.VeryLast;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = true;
		this.m.IsSerialized = false;
	}

	function isHiggarianAttack( _skill )
	{
		if (_skill == null || !_skill.isAttack())
			return false;

		local item = _skill.getItem();
		return !::MSU.isNull(item) && item.getID().find("weapon.ssu_higgarian_") == 0;
	}

	function isUndead( _entity )
	{
		local flags = _entity.getFlags();
		return flags.has("undead") && !flags.has("ghoul");
	}

	function isUndeadOrOccult( _entity )
	{
		if (_entity.getFlags().has("undead"))
			return true;

		local type = _entity.getType();
		return ::Legends.FavoriteEnemy.TypeOverride.Occult.find(type) != null || ::Legends.FavoriteEnemy.TypeOverride.Undead.find(type) != null;
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_targetEntity != null && this.isHiggarianAttack(_skill) && this.isUndeadOrOccult(_targetEntity))
			_properties.DamageTotalMult *= 1.25;
	}

	function onBeforeTargetHit( _skill, _targetEntity, _hitInfo )
	{
		if (!this.isHiggarianAttack(_skill) || !this.isUndeadOrOccult(_targetEntity))
			return;

		_hitInfo.DamageType = ::Const.Damage.DamageType.Burning;
		local injuries = ::Const.Damage.getApplicableInjuries(_hitInfo.DamageType, _hitInfo.BodyPart, _targetEntity);

		if (injuries.len() > 0)
			_hitInfo.Injuries = injuries;
	}

	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		if (!this.isHiggarianAttack(_skill) || !_targetEntity.isAlive() || _targetEntity.isDying() || !this.isUndead(_targetEntity))
			return;

		local user = this.getContainer().getActor();
		::Legends.Effects.grant(_targetEntity, ::Legends.Effect.LegendConsecrated, function( _effect ) {
			if (user.getFaction() == ::Const.Faction.Player)
				_effect.setActor(user);

			_effect.m.TurnsLeft = ::Math.max(_effect.m.TurnsLeft, ::Math.max(1, 2 + _targetEntity.getCurrentProperties().NegativeStatusEffectDuration));
		});
	}

});
