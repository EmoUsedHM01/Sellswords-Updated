::Mod_Sellswords.HookHelper.addFixed(::Const.World.Spawn.NomadRaiders, [
	{
		Weight = 100,
		MinR = 350,
		Type = this.Const.World.Spawn.Troops.NomadLeader,
		Cost = 40
	},
	{
		Weight = 100,
		MinR = 500,
		Type = this.Const.World.Spawn.Troops.Executioner,
		Cost = 60
	}
]);

::Mod_Sellswords.HookHelper.addFixed(::Const.World.Spawn.NomadDefenders, [
	{
		Weight = 100,
		MinR = 350,
		Type = this.Const.World.Spawn.Troops.NomadLeader,
		Cost = 40
	},
	{
		Weight = 100,
		MinR = 500,
		Type = this.Const.World.Spawn.Troops.Executioner,
		Cost = 60
	}
]);
