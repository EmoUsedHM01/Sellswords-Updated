::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/fire_handgonne_skill", function ( q ) {

	// handgonnes loaded with a bag of shot use Fire Shell instead
	q.isSsuAvailable <- function()
	{
		return !::Mod_Sellswords.Firearms.usesShot(this.getContainer().getActor());
	}

	q.getTooltip = @(__original) function()
	{
		local actor = this.getContainer().getActor();
		local tooltip = this.getDefaultTooltip();
		tooltip.push({
			id = 10,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Mod_Sellswords.Strings.fire_handgonne_skill.Tooltip1
		});
		tooltip.push(::Mod_Sellswords.Firearms.getAmmoTooltip(8, actor));

		if (!this.getItem().isLoaded())
			tooltip.push(::Mod_Sellswords.Firearms.getReloadTooltip(9));

		if (::Mod_Sellswords.Firearms.hasTakeAim(actor))
			tooltip.push(::Mod_Sellswords.Firearms.getTakeAimTooltip(6, ::Mod_Sellswords.Strings.fire_handgonne_skill.TakeAim));

		if (this.getContainer().hasPerk(::Legends.Perk.LegendBarrage))
			tooltip.push(::Mod_Sellswords.Firearms.getBarrageTooltip(7));

		return tooltip;
	}

	// can be fired while engaged in melee
	q.isUsable = @(__original) function()
	{
		return this.skill.isUsable() && this.getItem().isLoaded() && this.isSsuAvailable();
	}

	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		this.m.IsHidden = !this.isSsuAvailable();
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		this.m.FatigueCostMult = ::Mod_Sellswords.Firearms.isSpecialized(_properties) ? ::Const.Combat.WeaponSpecFatigueMult : 1.0;

		if (::Mod_Sellswords.Firearms.isSpecialized(_properties))
			this.m.MaxRange += 1;

		if (::Mod_Sellswords.Firearms.hasTakeAim(this.getContainer().getActor()))
			this.m.MaxRange += 1;
	}

	q.applyEffectToTargets = @(__original) function( _tag )
	{
		local hits = ::Legends.S.isEntityNullOrDead(_tag.User) ? 1 : ::Mod_Sellswords.Firearms.getHits(_tag.User);

		for (local i = 0; i < hits; ++i)
			__original(_tag);
	}

	q.onUse = @(__original) function( _user, _targetTile )
	{
		local ret = __original(_user, _targetTile);
		::Mod_Sellswords.Firearms.consumeTakeAim(_user);
		return ret;
	}

});
