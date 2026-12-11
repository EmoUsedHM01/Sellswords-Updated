this.ssu_brigand_agent <- this.inherit("scripts/ai/tactical/agents/bandit_melee_agent", {
	function onAddBehaviors()
	{
		this.bandit_melee_agent.onAddBehaviors();
		this.addBehavior(this.new("scripts/ai/tactical/behaviors/ai_engage_ranged"));
		this.addBehavior(this.new("scripts/ai/tactical/behaviors/ai_attack_handgonne"));
		this.addBehavior(this.new("scripts/ai/tactical/behaviors/ai_reload"));
	}

	function onUpdate()
	{
		this.bandit_melee_agent.onUpdate();
		local actor = this.m.Actor;
		local canShoot = false;

		foreach (gun in ::Mod_Sellswords.Firearms.getPistols(actor))
		{
			if (gun.isLoaded() || ::Mod_Sellswords.Firearms.getAmmo(actor) > 0)
				canShoot = true;
		}

		local inMelee = actor.isPlacedOnMap() && actor.getTile().hasZoneOfControlOtherThan(actor.getAlliedFactions());
		local isShooting = canShoot && !inMelee;
		local mult = this.m.Properties.BehaviorMult;
		mult[this.Const.AI.Behavior.ID.AttackHandgonne] = isShooting ? 1.5 : 0.0;
		mult[this.Const.AI.Behavior.ID.Reload] = isShooting ? 1.0 : 0.0;
		mult[this.Const.AI.Behavior.ID.EngageRanged] = isShooting ? 1.0 : 0.0;
		mult[this.Const.AI.Behavior.ID.EngageMelee] = isShooting ? 0.25 : 1.0;
	}

});
