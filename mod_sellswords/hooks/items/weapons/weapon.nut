::Mod_Sellswords.HooksMod.hook("scripts/items/weapons/weapon", function ( q ) {

	// heavy firearm ammo wears the barrel out faster
	q.onUse = @(__original) function( _skill )
	{
		__original(_skill);
		local actor = this.getContainer().getActor();

		if (!actor.isPlayerControlled() || !_skill.isRanged() || this.m.ConditionMax <= 1 || this.m.Condition <= 0 || !::Mod_Sellswords.Firearms.isFirearm(this))
			return;

		local wear = ::Mod_Sellswords.Firearms.getWear(actor);

		if (wear > 1)
			this.lowerCondition(::Const.Combat.WeaponDurabilityLossOnUse * (wear - 1));
	}

});
