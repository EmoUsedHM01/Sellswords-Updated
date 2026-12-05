::Mod_Sellswords.HookHelper.addFixed(::Const.World.Spawn.OrcRaiders, [
	{
		Weight = 100,
		MinR = 350,
		Type = this.Const.World.Spawn.Troops.SsuOrcPackleader,
		Cost = 40,
	},
	{
		Weight = 100,
		MinR = 550,
		Type = this.Const.World.Spawn.Troops.SsuOrcPackleader,
		Cost = 40
	},
	{
		Weight = 100,
		MinR = 750,
		Type = this.Const.World.Spawn.Troops.SsuOrcPackleader,
		Cost = 40,
		MinGuards = 1,
		MaxGuards = 1,
		MaxGuardsWeight = 50,
		Guards = [
			{
				Type = this.Const.World.Spawn.Troops.LegendOrcBehemoth,
				Cost = 40,
				function Weight(scale) {
					return 50;
				}
			},
			{
				Type = this.Const.World.Spawn.Troops.LegendOrcElite,
				Cost = 40,
				function Weight(scale) {
					return 50;
				}
			}
		]
	}
]);

::Mod_Sellswords.HookHelper.addTroops(::Const.World.Spawn.OrcRaiders, [
	{
		Weight = 1,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuOrcWarlock,
				MinR = 550,
				Cost = 100,
				Roll = true,
				MaxCount = 2
			}
		]
	},
	{
		Weight = 10,
		MinR = 500,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuOrcGrunt,
				Cost = 22
			}
		]
	},
	{
		Weight = 10,
		MinR = 650,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuOrcVanguard,
				Cost = 45
			}
		]
	}
]);

::Mod_Sellswords.HookHelper.addFixed(::Const.World.Spawn.OrcDefenders, [
	{
		Weight = 100,
		MinR = 300,
		Type = this.Const.World.Spawn.Troops.SsuOrcPackleader,
		Cost = 40,
	},
	{
		Weight = 100,
		MinR = 500,
		Type = this.Const.World.Spawn.Troops.SsuOrcPackleader,
		Cost = 40
	}
]);

::Mod_Sellswords.HookHelper.addTroops(::Const.World.Spawn.OrcDefenders, [
	{
		Weight = 5,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuOrcWarlock,
				MinR = 550,
				Cost = 100,
				Roll = true,
				MaxCount = 2
			}
		]
	},
	{
		Weight = 10,
		MinR = 500,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuOrcGrunt,
				Cost = 22
			}
		]
	},
	{
		Weight = 10,
		MinR = 650,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuOrcVanguard,
				Cost = 45
			}
		]
	}
]);

::Mod_Sellswords.HookHelper.addFixed(::Const.World.Spawn.OrcBoss, [
	{
		Weight = 100
		Type = this.Const.World.Spawn.Troops.SsuOrcPackleader,
		Cost = 40
	},
	{
		Weight = 100,
		MinR = 400,
		Type = this.Const.World.Spawn.Troops.SsuOrcPackleader,
		Cost = 40,
		MinGuards = 1,
		MaxGuards = 1,
		MaxGuardsWeight = 50,
		Guards = [
			{
				Type = this.Const.World.Spawn.Troops.LegendOrcBehemoth,
				Cost = 40,
				function Weight(scale) {
					return 50;
				}
			},
			{
				Type = this.Const.World.Spawn.Troops.LegendOrcElite,
				Cost = 40,
				function Weight(scale) {
					return 50;
				}
			}
		]
	},
	{
		Weight = 100,
		MinR = 600,
		Type = this.Const.World.Spawn.Troops.SsuOrcPackleader,
		Cost = 40
	},
	{
		Weight = 100,
		MinR = 800,
		Type = this.Const.World.Spawn.Troops.SsuOrcPackleader,
		Cost = 40,
		MinGuards = 1,
		MaxGuards = 1,
		MaxGuardsWeight = 50,
		Guards = [
			{
				Type = this.Const.World.Spawn.Troops.LegendOrcElite,
				Cost = 40,
				function Weight(scale) {
					return 100;
				}
			}
		]
	}
]);

::Mod_Sellswords.HookHelper.addTroops(::Const.World.Spawn.OrcBoss, [
	{
		Weight = 10,
		MinR = 500,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuOrcGrunt,
				Cost = 22
			}
		]
	},
	{
		Weight = 10,
		MinR = 650,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuOrcVanguard,
				Cost = 45
			}
		]
	}
]);

::Mod_Sellswords.HookHelper.addTroops(::Const.World.Spawn.YoungOrcsAndBerserkers, [
	{
		Weight = 20,
		MinR = 500,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuOrcGrunt,
				Cost = 22
			}
		]
	},
	{
		Weight = 10,
		MinR = 650,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuOrcVanguard,
				Cost = 45
			}
		]
	}
]);

::Mod_Sellswords.HookHelper.addTroops(::Const.World.Spawn.BerserkersOnly, [
	{
		Weight = 10,
		MinR = 650,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuOrcVanguard,
				Cost = 45
			}
		]
	}
]);
