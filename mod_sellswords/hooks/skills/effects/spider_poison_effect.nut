::Mod_Sellswords.HooksMod.hook("scripts/skills/effects/spider_poison_effect", function ( q ) {

	q.getDamage = @(__original) function()
	{
		local damage = __original();

		if (("Assets" in this.World) && this.World.Assets != null && this.World.Assets.getCombatDifficulty() == this.Const.Difficulty.Legendary)
			damage *= 2;

		if (this.getContainer().hasSkill("perk.hold_out"))
			damage *= 0.75;

		return damage;
	}

});