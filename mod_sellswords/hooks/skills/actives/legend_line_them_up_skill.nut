::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/legend_line_them_up_skill", function ( q ) {

	q.m.IsSsuAimed <- false;

	// only matchlocks loaded with a powder bag line them up
	q.isSsuAvailable <- function()
	{
		return ::Mod_Sellswords.Firearms.isMatchlock(this.getItem()) && ::Mod_Sellswords.Firearms.usesPowder(this.getContainer().getActor());
	}

	q.getSsuTargets <- function()
	{
		return ::Mod_Sellswords.Firearms.isSpecialized(this.getContainer().getActor().getCurrentProperties()) ? 4 : 3;
	}

	q.create = @(__original) function()
	{
		__original();
		this.m.Description = ::Mod_Sellswords.Strings.legend_line_them_up_skill.Description;
	}

	q.getTooltip = @(__original) function()
	{
		local actor = this.getContainer().getActor();
		local tooltip = this.getDefaultTooltip();
		tooltip.push({
			id = 10,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.legend_line_them_up_skill.Tooltip1, this.getSsuTargets())
		});
		tooltip.push(::Mod_Sellswords.Firearms.getAmmoTooltip(8, actor));

		if (!this.getItem().isLoaded())
			tooltip.push(::Mod_Sellswords.Firearms.getReloadTooltip(9));

		if (::Mod_Sellswords.Firearms.hasTakeAim(actor))
			tooltip.push(::Mod_Sellswords.Firearms.getTakeAimTooltip(6, ::Mod_Sellswords.Strings.legend_line_them_up_skill.TakeAim));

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

		// the scatter falls 2 tiles short of a single shot
		if (this.getItem() != null)
			this.m.MaxRange = ::Math.max(2, this.getItem().getRangeMax() - 2) + (::Mod_Sellswords.Firearms.isSpecialized(_properties) ? 1 : 0);
	}

	q.getAffectedTiles = @(__original) function( _targetTile )
	{
		local ret = [
			_targetTile
		];
		local ownTile = this.getContainer().getActor().getTile();
		local dir = ownTile.getDirectionTo(_targetTile);
		local targets = this.getSsuTargets();
		local forwardTile = _targetTile;

		for (local i = 1; i < targets && forwardTile.hasNextTile(dir); ++i)
		{
			forwardTile = forwardTile.getNextTile(dir);

			if (::Math.abs(forwardTile.Level - ownTile.Level) <= 1)
				ret.push(forwardTile);
		}

		return ret;
	}

	q.onUse = @(__original) function( _user, _targetTile )
	{
		this.m.IsSsuAimed = ::Mod_Sellswords.Firearms.consumeTakeAim(_user);
		return __original(_user, _targetTile);
	}

	q.applyEffectToTargets = @(__original) function( _tag )
	{
		// an aimed scatter passes allies by
		if (this.m.IsSsuAimed)
			_tag.Targets = _tag.Targets.filter(@(_idx, _tile) !_tile.IsOccupiedByActor || !_tile.getEntity().isAlliedWith(_tag.User));

		this.m.IsSsuAimed = false;
		local hits = ::Legends.S.isEntityNullOrDead(_tag.User) ? 1 : ::Mod_Sellswords.Firearms.getHits(_tag.User);

		for (local i = 0; i < hits; ++i)
			__original(_tag);
	}

});
