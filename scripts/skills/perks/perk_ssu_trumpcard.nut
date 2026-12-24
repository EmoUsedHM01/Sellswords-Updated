this.perk_ssu_trumpcard <- this.inherit("scripts/skills/skill", {
	m = {
		Opponents = []
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuTrumpcard);
		this.m.Icon = "skills/status_effect_06.png";
		this.m.IconMini = "status_effect_06_mini";
		this.m.Type = this.Const.SkillType.Perk | this.Const.SkillType.StatusEffect;
	}

	function isHidden()
	{
		return this.m.Opponents.len() == 0;
	}

	function getOpponentEntry(_entityID)
	{
		foreach (opponentEntry in this.m.Opponents)
		{
			if (opponentEntry == _entityID)
			{
				return opponentEntry;
			}
		}

		return null;
	}

	function getTooltip()
	{
		local tooltip = this.skill.getTooltip();

		tooltip.push(
			{
				id = 10,
				type = "text",
				icon = "ui/icons/plus.png",
				text = ::SSU.Strings.perk_ssu_trumpcard.Tooltip1
			}
		);		

		foreach (opponentEntry in this.m.Opponents)
		{
			local opponent = this.Tactical.getEntityByID(opponentEntry);
			if (opponent == null || !opponent.isPlacedOnMap() || !opponent.isAlive() || opponent.isDying())
			{
				continue;
			}

			tooltip.push(
				{
					id = 10,
					type = "text",
					icon = "ui/orientation/" + opponent.getOverlayImage() + ".png",
					text = ::SSU.text(::SSU.Strings.perk_ssu_trumpcard.Tooltip2, opponent.getName())
				}
			);
		}

		return tooltip;
	}

	function procIfApplicable(_entity, _skill)
	{
		local actor = this.getContainer().getActor();

		if (!actor.isPlacedOnMap() || actor.getMoraleState() == this.Const.MoraleState.Fleeing)
		{
			return;
		}

		if (_skill == null || !_skill.isAttack() || _skill.isRanged() || _entity == null || _entity.isAlliedWith(actor))
		{
			return;
		}

		foreach (opponentEntry in this.m.Opponents)
		{
			if (opponentEntry == _entity.getID())
			{
				return;
			}
		}

		this.m.Opponents.push(_entity.getID());
	}

	function onUpdate( _properties )
	{
		for (local i = this.m.Opponents.len() - 1; i >= 0; i--)
		{
			local e = this.Tactical.getEntityByID(this.m.Opponents[i]);
			if (e == null || !e.isAlive())
			{
				this.m.Opponents.remove(i);
			}
		}
	}

	// distracts an opponent the first time they are attacked in melee
	function distract( _entity, _skill )
	{
		if (_entity == null || _skill == null || !_skill.isAttack() || _skill.isRanged())
			return;

		if (!_entity.isAlive() || _entity.isDying() || this.getOpponentEntry(_entity.getID()) != null)
			return;

		_entity.getSkills().add(this.new("scripts/skills/effects/distracted_effect"));
	}

	// the target of the attack is distracted before the attack is rolled
	function onBeforeAnySkillExecuted( _skill, _targetTile, _targetEntity, _forFree )
	{
		this.distract(_targetEntity, _skill);
		this.procIfApplicable(_targetEntity, _skill);
	}

	// anyone else the attack reaches is distracted as it lands
	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		this.distract(_targetEntity, _skill);
		this.procIfApplicable(_targetEntity, _skill);
	}

	function onTargetMissed( _skill, _targetEntity )
	{
		if (_targetEntity == null || !_targetEntity.isAttackable())
			return;

		this.distract(_targetEntity, _skill);
		this.procIfApplicable(_targetEntity, _skill);
	}

	function onCombatFinished()
	{
		this.skill.onCombatFinished();
		this.m.Opponents.clear();
	}
});
