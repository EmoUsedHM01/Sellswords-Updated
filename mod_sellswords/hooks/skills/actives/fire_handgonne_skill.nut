::SSU.HooksMod.hook("scripts/skills/actives/fire_handgonne_skill", function ( q ) {

	// handgonnes loaded with a bag of shot use Fire Shell instead
	q.isSsuAvailable <- function()
	{
		return !::SSU.Firearms.usesShot(this.getContainer().getActor());
	}

	q.getTooltip = @(__original) function()
	{
		local actor = this.getContainer().getActor();
		local tooltip = this.getDefaultTooltip();
		tooltip.push({
			id = 10,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.fire_handgonne_skill.Tooltip1
		});
		tooltip.push(::SSU.Firearms.getAmmoTooltip(8, actor));

		if (!this.getItem().isLoaded())
			tooltip.push(::SSU.Firearms.getReloadTooltip(9));

		if (::SSU.Firearms.hasTakeAim(actor))
			tooltip.push(::SSU.Firearms.getTakeAimTooltip(6, ::SSU.Strings.fire_handgonne_skill.TakeAim));

		if (this.getContainer().hasPerk(::Legends.Perk.LegendBarrage))
			tooltip.push(::SSU.Firearms.getBarrageTooltip(7));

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
		this.m.FatigueCostMult = ::SSU.Firearms.isSpecialized(_properties) ? ::Const.Combat.WeaponSpecFatigueMult : 1.0;

		if (::SSU.Firearms.isSpecialized(_properties))
			this.m.MaxRange += 1;

		if (::SSU.Firearms.hasTakeAim(this.getContainer().getActor()))
			this.m.MaxRange += 1;
	}

	q.applyEffectToTargets = @(__original) function( _tag )
	{
		local hits = ::Legends.S.isEntityNullOrDead(_tag.User) ? 1 : ::SSU.Firearms.getHits(_tag.User);

		for (local i = 0; i < hits; ++i)
			__original(_tag);
	}

	q.onUse = @(__original) function( _user, _targetTile )
	{
		local ret = __original(_user, _targetTile);
		::SSU.Firearms.consumeTakeAim(_user);
		return ret;
	}

});
