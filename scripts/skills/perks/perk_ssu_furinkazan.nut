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
		this.m.ID = "perk.ssu_furinkazan";
		this.m.Name = this.Const.Strings.PerkName.SsuFurinkazan;
		this.m.Description = this.Const.Strings.PerkDescription.SsuFurinkazan;
		this.m.Icon = "ui/perks/ssu_furinkazan.png";
		this.m.Type = this.Const.SkillType.Perk;
		this.m.Order = this.Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	function onUpdate( _properties )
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
