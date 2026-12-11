this.ssu_brigand_captain_agent <- this.inherit("scripts/ai/tactical/agents/bandit_melee_agent", {
	function onAddBehaviors()
	{
		this.bandit_melee_agent.onAddBehaviors();

		foreach (script in ["ai_engage_ranged", "ai_attack_handgonne"])
		{
			local behavior = this.new("scripts/ai/tactical/behaviors/" + script);
			behavior.m.PossibleSkills = [
				"actives.ssu_rapid_shots"
			];
			this.addBehavior(behavior);
		}
	}

	function onUpdate()
	{
		this.bandit_melee_agent.onUpdate();
		this.drawBlades();
		local gun = this.m.Actor.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand);
		local isShooting = ::Mod_Sellswords.Firearms.isFlintlocks(gun) && gun.isLoaded();
		local mult = this.m.Properties.BehaviorMult;
		mult[this.Const.AI.Behavior.ID.AttackHandgonne] = isShooting ? 2.0 : 0.0;
		mult[this.Const.AI.Behavior.ID.EngageRanged] = isShooting ? 1.0 : 0.0;
		mult[this.Const.AI.Behavior.ID.EngageMelee] = isShooting ? 0.25 : 1.0;
	}

	function drawBlades()
	{
		local actor = this.m.Actor;

		if (!actor.isPlacedOnMap() || actor.getSkills().isBusy())
			return;

		local items = actor.getItems();
		local gun = items.getItemAtSlot(this.Const.ItemSlot.Mainhand);

		if (!::Mod_Sellswords.Firearms.isFlintlocks(gun) || gun.isLoaded())
			return;

		local blades = [];

		foreach (item in items.getAllItemsAtSlot(this.Const.ItemSlot.Bag))
		{
			if (blades.len() < 2 && item.isItemType(this.Const.Items.ItemType.MeleeWeapon))
				blades.push(item);
		}

		if (blades.len() == 0)
			return;

		items.unequip(gun);

		foreach (blade in blades)
		{
			items.removeFromBag(blade);
			items.equip(blade);
		}

		items.addToBag(gun);
	}

});
