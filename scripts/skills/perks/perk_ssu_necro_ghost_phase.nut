this.perk_ssu_necro_ghost_phase <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "perk.ssu_necro_ghost_phase";
		this.m.Name = this.Const.Strings.PerkName.SsuNecroGhostPhase;
		this.m.Description = this.Const.Strings.PerkDescription.SsuNecroGhostPhase;
		this.m.Icon = "ui/perks/ssu_necro_ghost_phase.png";
		this.m.Type = this.Const.SkillType.Perk;
		this.m.Order = this.Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	function onAdded()
	{
		if (!::Legends.Actives.has(this, ::Legends.Active.SsuNecroGhostPhaseThrough))
			::Legends.Actives.grant(this, ::Legends.Active.SsuNecroGhostPhaseThrough);
	}

	function onRemoved()
	{
		::Legends.Actives.remove(this, ::Legends.Active.SsuNecroGhostPhaseThrough);
	}

});