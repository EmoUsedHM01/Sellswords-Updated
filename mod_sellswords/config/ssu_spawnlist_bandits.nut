::Mod_Sellswords.HookHelper.addTroops(::Const.World.Spawn.BanditRoamers, [
	{
		Weight = 10,
		MinR = 225,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuSquireLow,
				Cost = 25,
				Roll = true
			}
		]
	},
	{
		Weight = 20,
		MinR = 0.4 * 385,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuPeasantbutcher,
				Cost = 20,
				MaxCount = 2
			},
			{
				Type = this.Const.World.Spawn.Troops.SsuPeasantminstrel,
				Cost = 20,
				MaxCount = 2
			},
			{
				Type = this.Const.World.Spawn.Troops.SsuPeasantblacksmith,
				MinR = 0.7 * 385,
				Cost = 20,
				MaxCount = 2
			}
		]
	}
]);

::Mod_Sellswords.HookHelper.addTroops(::Const.World.Spawn.BanditScouts, [
	{
		Weight = 10,
		MinR = 225,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuSquireLow,
				Cost = 25,
				Roll = true
			}
		]
	},
	{
		Weight = 20,
		MinR = 150,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuPeasantbutcher,
				Cost = 20,
				MaxCount = 2
			},
			{
				Type = this.Const.World.Spawn.Troops.SsuPeasantminstrel,
				Cost = 20,
				MaxCount = 2
			},
			{
				Type = this.Const.World.Spawn.Troops.SsuPeasantblacksmith,
				MinR = 0.7 * 385,
				Cost = 20,
				MaxCount = 2
			}
		]
	}
]);

::Mod_Sellswords.HookHelper.addFixed(::Const.World.Spawn.BanditRaiders, [
	{
		Weight = 100,
		MinR = 250,
		MaxR = 499,
		Type = this.Const.World.Spawn.Troops.BanditLeader,
		Cost = 40
	},
	{
		Weight = 100,
		MinR = 400,
		Type = this.Const.World.Spawn.Troops.HedgeKnight,
		Cost = 60,
		Roll = true
		MinGuards = 1,
		MaxGuards = 2,
		MaxGuardsWeight = 30,
		Guards = [
			{
				Type = this.Const.World.Spawn.Troops.SsuSquireLow,
				Cost = 15,
				function Weight( scale )
				{
					return 100;
				}

			}
		]
	}
]);

::Mod_Sellswords.HookHelper.addTroops(::Const.World.Spawn.BanditRaiders, [
	{
		Weight = 16,
		MinR = 225,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuBrigand,
				Cost = 22
			},
			{
				MinR = 400,
				Type = this.Const.World.Spawn.Troops.SsuBrigandVeteran,
				Cost = 32
			}
		]
	},
	{
		Weight = 10,
		MinR = 225,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuSquireLow,
				Cost = 25,
				Roll = true
			}
		]
	},
	{
		Weight = 1,
		MinR = 500,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.HedgeKnight,
				Cost = 60,
				Roll = true,
				MinGuards = 1,
				MaxGuards = 2,
				MaxGuardsWeight = 30,
				Guards = [
					{
						Type = this.Const.World.Spawn.Troops.SsuSquireLow,
						Cost = 15,
						function Weight( scale )
						{
							return 100;
						}

					}
				]
			}
		]
	},
	{
		Weight = 1,
		MinR = 400,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuSlayer,
				Cost = 50,
				Roll = true
			}
		]
	},
	{
		Weight = 20,
		MinR = 175,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuPeasantbutcher,
				Cost = 20,
				MaxCount = 2
			},
			{
				Type = this.Const.World.Spawn.Troops.SsuPeasantminstrel,
				Cost = 20,
				MaxCount = 2
			},
			{
				Type = this.Const.World.Spawn.Troops.SsuPeasantblacksmith,
				MinR = 0.7 * 385,
				Cost = 20,
				MaxCount = 2
			},
			{
				Type = this.Const.World.Spawn.Troops.SsuOutlander,
				MinR = 0.6 * 385,
				Cost = 20
			}
		]
	}
]);

::Mod_Sellswords.HookHelper.addFixed(::Const.World.Spawn.BanditDefenders, [
	{
		Weight = 100,
		MinR = 250,
		MaxR = 499,
		Type = this.Const.World.Spawn.Troops.BanditLeader,
		Cost = 40
	},
	{
		Weight = 100,
		MinR = 400,
		Type = this.Const.World.Spawn.Troops.HedgeKnight,
		Cost = 60,
		Roll = true
		MinGuards = 1,
		MaxGuards = 2,
		MaxGuardsWeight = 30,
		Guards = [
			{
				Type = this.Const.World.Spawn.Troops.SsuSquireLow,
				Cost = 15,
				function Weight( scale )
				{
					return 100;
				}

			}
		]
	}
]);

::Mod_Sellswords.HookHelper.addTroops(::Const.World.Spawn.BanditDefenders, [
	{
		Weight = 16,
		MinR = 225,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuBrigand,
				Cost = 22
			},
			{
				MinR = 400,
				Type = this.Const.World.Spawn.Troops.SsuBrigandVeteran,
				Cost = 32
			}
		]
	},
	{
		Weight = 10,
		MinR = 225,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuSquireLow,
				Cost = 25,
				Roll = true
			}
		]
	},
	{
		Weight = 15,
		MinR = 130,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuPeasantbutcher,
				Cost = 20,
				MaxCount = 2
			},
			{
				Type = this.Const.World.Spawn.Troops.SsuPeasantminstrel,
				Cost = 20,
				MaxCount = 2
			},
			{
				Type = this.Const.World.Spawn.Troops.SsuPeasantblacksmith,
				MinR = 0.7 * 385,
				Cost = 20,
				MaxCount = 2
			},
			{
				Type = this.Const.World.Spawn.Troops.SsuOutlander,
				MinR = 0.6 * 385,
				Cost = 20
			}
		]
	},
	{
		Weight = 1,
		MinR = 500,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.HedgeKnight,
				Cost = 80,
				Roll = true,
				MinGuards = 1,
				MaxGuards = 2,
				MaxGuardsWeight = 40,
				Guards = [
					{
						Type = this.Const.World.Spawn.Troops.SsuSquireLow,
						Cost = 15,
						function Weight( scale )
						{
							return 100;
						}

					}
				]
			},
			{
				Type = this.Const.World.Spawn.Troops.SsuHedgeKnight,
				Cost = 80,
				Roll = true,
				MinGuards = 1,
				MaxGuards = 2,
				MaxGuardsWeight = 40,
				Guards = [
					{
						Type = this.Const.World.Spawn.Troops.SsuSquireLow,
						Cost = 15,
						function Weight( scale )
						{
							return 100;
						}

					}
				]
			}
		]
	},
	{
		Weight = 1,
		MinR = 400,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuSlayer,
				Cost = 50,
				Roll = true
			}
		]
	}
]);

::Mod_Sellswords.HookHelper.addFixed(::Const.World.Spawn.BanditBoss, [
	{
		Weight = 100,
		MinR = 180,
		Type = this.Const.World.Spawn.Troops.LegendPeasantMonk,
		Cost = 40
	},
	{
		Weight = 100,
		MinR = 400,
		Type = this.Const.World.Spawn.Troops.HedgeKnight,
		Cost = 60,
		Roll = true
		MinGuards = 1,
		MaxGuards = 2,
		MaxGuardsWeight = 30,
		Guards = [
			{
				Type = this.Const.World.Spawn.Troops.SsuSquireLow,
				Cost = 15,
				function Weight( scale )
				{
					return 100;
				}

			}
		]
	},
	{
		Weight = 100,
		MinR = 550,
		Type = this.Const.World.Spawn.Troops.Swordmaster,
		Cost = 40
	}
]);

::Mod_Sellswords.HookHelper.addTroops(::Const.World.Spawn.BanditBoss, [
	{
		Weight = 16,
		MinR = 225,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuBrigand,
				Cost = 22
			},
			{
				MinR = 400,
				Type = this.Const.World.Spawn.Troops.SsuBrigandVeteran,
				Cost = 32
			}
		]
	},
	{
		Weight = 10,
		MinR = 225,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuSquireLow,
				Cost = 25,
				Roll = true
			}
		]
	},
	{
		Weight = 1,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.HedgeKnight,
				Cost = 40,
				Roll = true,
				MinGuards = 1,
				MaxGuards = 2,
				MaxGuardsWeight = 20,
				Guards = [
					{
						Type = this.Const.World.Spawn.Troops.SsuSquireLow,
						Cost = 20,
						function Weight( scale )
						{
							return 100;
						}

					}
				]
			}
		]
	},
	{
		Weight = 1,
		MinR = 400,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuSlayer,
				Cost = 50,
				Roll = true
			}
		]
	}
]);

::Mod_Sellswords.HookHelper.addFixed(::Const.World.Spawn.BanditArmy, [
	{
		Weight = 100,
		MinR = 400,
		Type = this.Const.World.Spawn.Troops.HedgeKnight,
		Cost = 60,
		Roll = true
		MinGuards = 1,
		MaxGuards = 2,
		MaxGuardsWeight = 30,
		Guards = [
			{
				Type = this.Const.World.Spawn.Troops.SsuSquireLow,
				Cost = 15,
				function Weight( scale )
				{
					return 100;
				}

			}
		]
	}
]);

::Mod_Sellswords.HookHelper.addTroops(::Const.World.Spawn.BanditArmy, [
	{
		Weight = 16,
		MinR = 225,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuBrigand,
				Cost = 22
			},
			{
				MinR = 400,
				Type = this.Const.World.Spawn.Troops.SsuBrigandVeteran,
				Cost = 32
			}
		]
	},
	{
		Weight = 10,
		MinR = 225,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuSquireLow,
				Cost = 25,
				Roll = true
			}
		]
	},
	{
		Join = ::Const.World.Spawn.Troops.HedgeKnight,
		Weight = 4,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.HedgeKnight,
				Cost = 50,
				Roll = true,
				MinGuards = 1,
				MaxGuards = 2,
				MaxGuardsWeight = 30,
				Guards = [
					{
						Type = this.Const.World.Spawn.Troops.SsuSquireLow,
						Cost = 15,
						function Weight( scale )
						{
							return 100;
						}

					}
				]
			}
		]
	},
	{
		Weight = 1,
		MinR = 400,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuSlayer,
				Cost = 50,
				Roll = true
			}
		]
	},
	{
		Weight = 15,
		MinR = 130,
		Types = [
			{
				Type = this.Const.World.Spawn.Troops.SsuPeasantbutcher,
				Cost = 20,
				MaxCount = 2
			},
			{
				Type = this.Const.World.Spawn.Troops.SsuPeasantminstrel,
				Cost = 20,
				MaxCount = 2
			},
			{
				Type = this.Const.World.Spawn.Troops.SsuPeasantblacksmith,
				MinR = 0.7 * 385,
				Cost = 20,
				MaxCount = 2
			},
			{
				Type = this.Const.World.Spawn.Troops.SsuOutlander,
				MinR = 0.6 * 385,
				Cost = 20
			}
		]
	}
]);

::Mod_Sellswords.HookHelper.addFixed(::Const.World.Spawn.BanditsDisguisedAsDirewolves, [
	{
		MinR = 180,
		Weight = 100,
		Type = this.Const.World.Spawn.Troops.SsuBanditleaderwolf,
		Cost = 20
	}
]);

foreach (party in [::Const.World.Spawn.BanditRaiders, ::Const.World.Spawn.BanditDefenders])
{
	::Mod_Sellswords.HookHelper.addFixed(party, [
		{
			Weight = 2,
			Type = this.Const.World.Spawn.Troops.SsuBrigandCaptain,
			MinR = 500,
			Cost = 40,
			MinCount = 1,
			MaxCount = 3
		}
	]);
}

::Mod_Sellswords.HookHelper.addFixed(::Const.World.Spawn.BanditBoss, [
	{
		Type = this.Const.World.Spawn.Troops.SsuBrigandCaptain,
		Weight = 1,
		Cost = 25,
		Roll = true,
		MinCount = 1,
		MaxCount = 3
	}
]);

::Mod_Sellswords.HookHelper.addFixed(::Const.World.Spawn.BanditArmy, [
	{
		Type = this.Const.World.Spawn.Troops.SsuBrigandCaptain,
		Weight = 20,
		Cost = 1,
		MinCount = 2,
		MaxCount = 4,
		Roll = true
	}
]);
