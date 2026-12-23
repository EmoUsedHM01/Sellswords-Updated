this.perk_ssu_furinkazan <- this.inherit("scripts/skills/skill", {
	m = {
		Skills = [
			::Legends.Actives.getID(::Legends.Active.Lunge), // Lunge and Great Lunge
			::Legends.Actives.getID(::Legends.Active.LegendStrafingRun),
			::Legends.Actives.getID(::Legends.Active.LegendIntoTheFray),
			::Legends.Actives.getID(::Legends.Active.LegendHorseCharge),
			"actives.ssu_charge" // Audacious Charge
		]
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuFurinkazan);
		this.m.Order = ::Const.SkillOrder.VeryLast;
	}

	function onAfterUpdate( _properties )
	{
		foreach (id in this.m.Skills)
		{
			_properties.SkillCostAdjustments.push({
				ID = id,
				APAdjust = -1,
				FatigueMultAdjust = 0.5
			});
		}
	}

});
