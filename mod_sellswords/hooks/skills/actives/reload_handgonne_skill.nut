::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/reload_handgonne_skill", function ( q ) {

	q.isSsuFlintlocks <- function()
	{
		return ::Mod_Sellswords.Firearms.isLoadedByShot(this.getItem());
	}

	q.getSsuReloadTarget <- function()
	{
		return ::Mod_Sellswords.Firearms.getReloadTarget(this.getContainer().getActor(), this.getItem());
	}

	q.onAfterUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		local specialized = ::Mod_Sellswords.Firearms.isSpecialized(_properties);
		this.m.FatigueCostMult = specialized ? ::Const.Combat.WeaponSpecFatigueMult : 1.0;
		this.m.ActionPointCost = specialized ? 6 : 9;

		if (this.getContainer().hasPerk(::Legends.Perk.LegendSpecialistInventor))
			this.m.ActionPointCost -= 1;

		// a single pistol is quicker to load than a long gun
		if (this.isSsuFlintlocks())
		{
			this.m.ActionPointCost = ::Math.ceil(this.m.ActionPointCost * 0.5).tointeger();
			this.m.FatigueCostMult *= 0.5;
		}
	}

	q.isUsable = @(__original) function()
	{
		if (!this.isSsuFlintlocks())
			return __original();

		if (!::Tactical.isActive())
			return true;

		local actor = this.getContainer().getActor();
		return this.skill.isUsable() && ::Mod_Sellswords.Firearms.getAmmo(actor) > 0 && this.getSsuReloadTarget() != null && !actor.getTile().hasZoneOfControlOtherThan(actor.getAlliedFactions());
	}

	q.onUse = @(__original) function( _user, _targetTile )
	{
		if (!this.isSsuFlintlocks())
			return __original(_user, _targetTile);

		local gun = this.getSsuReloadTarget();

		if (gun == null)
			return false;

		this.consumeAmmo();
		gun.loadPistol();
		return true;
	}

	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);

		if (this.isSsuFlintlocks())
			this.m.IsHidden = this.getSsuReloadTarget() == null;
	}

});
