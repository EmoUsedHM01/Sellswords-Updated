this.ssu_afarit_stone_skill <- this.inherit("scripts/skills/actives/sling_stone_skill", {
	m = {},
	function create()
	{
		this.sling_stone_skill.create();
		this.m.ID = "actives.ssu_afarit_stone";
		this.m.IsShowingBlockedTiles = false;
		this.m.Description = ::SSU.Strings.ssu_afarit_stone_skill.Description;
	}

	function getTooltip()
	{
		local ret = this.sling_stone_skill.getTooltip();
		ret.push({
			id = 10,
			type = "text",
			icon = "ui/icons/hitchance.png",
			text = ::SSU.Strings.ssu_afarit_stone_skill.Tooltip1
		});
		ret.push({
			id = 11,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.ssu_afarit_stone_skill.Tooltip2
		});
		return ret;
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		this.sling_stone_skill.onAnySkillUsed(_skill, _targetEntity, _properties);

		if (_skill == this)
		{
			_properties.HitChanceAdditionalWithEachTile = 0;
			_properties.HitChanceWithEachTileMult = 0.0;
			_properties.RangedAttackBlockedChanceMult = 0.0;
		}
	}

	function onUse( _user, _targetTile )
	{
		if (!_user.isHiddenToPlayer() || _targetTile.IsVisibleForPlayer)
		{
			this.getContainer().setBusy(true);
			local tag = {
				Skill = this,
				User = _user,
				TargetTile = _targetTile
			};
			this.Time.scheduleEvent(this.TimeUnit.Virtual, this.m.Delay, this.onPerformAttack, tag);

			if (!_user.isPlayerControlled() && _targetTile.getEntity().isPlayerControlled())
				_user.getTile().addVisibilityForFaction(this.Const.Faction.Player);

			return true;
		}

		local success = this.attackEntity(_user, _targetTile.getEntity());
		this.summonIfrit(_user, _targetTile, success);
		return success;
	}

	function onPerformAttack( _tag )
	{
		_tag.Skill.getContainer().setBusy(false);
		local success = _tag.Skill.attackEntity(_tag.User, _tag.TargetTile.getEntity());
		_tag.Skill.summonIfrit(_tag.User, _tag.TargetTile, success);
		return success;
	}

	function summonIfrit( _user, _targetTile, _isHit )
	{
		local effect = this.getContainer().getSkillByID("effects.ssu_legendary_sling");

		if (effect != null)
			effect.summonIfrit(_user, _targetTile, _isHit);
	}

});
