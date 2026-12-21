::SSU.HooksMod.hook("scripts/entity/world/locations/legendary/unique_goblin_city_location", function ( q ) {

	q.onBeforeCombatStarted = @(__original) function()
	{
		__original();

		if (this.getFlags().get("SsuGoblinKing"))
			return;

		this.getFlags().set("SsuGoblinKing", true);
		this.Const.World.Common.addTroop(this, {
			Type = this.Const.World.Spawn.Troops.SsuGoblinKing
		}, false);
	}

});
