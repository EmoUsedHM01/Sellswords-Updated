::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/split_shield", function ( q ) {

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		if (this.getContainer().hasSkill("perk.ssu_grandslam"))
			this.m.ActionPointCost += 1;
	}

	q.onUse = @(__original) function( _user, _targetTile )
	{
		local shield = _targetTile.getEntity().getItems().getItemAtSlot(this.Const.ItemSlot.Offhand);
		local ret = __original(_user, _targetTile);

		if (ret && shield != null && shield.getCondition() == 0 && this.getContainer().hasSkill("perk.legend_smashing_shields"))
		{
			local sms = this.getContainer().getSkillByID("actives.split_shield");
			local fatrefund = sms.m.FatigueCost;
			_user.setFatigue(this.Math.max(0, _user.getFatigue() - 0.5 * fatrefund));
		}

		return ret;
	}

});