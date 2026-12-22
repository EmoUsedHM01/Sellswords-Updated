this.perk_ssu_necro_mummy_insect_breath <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "perk.ssu_necro_mummy_insect_breath";
		this.m.Name = this.Const.Strings.PerkName.SsuNecroMummyInsectBreath;
		this.m.Description = this.Const.Strings.PerkDescription.SsuNecroMummyInsectBreath;
		this.m.Icon = "ui/perks/ssu_necro_mummy_insect_breath.png";
		this.m.Type = this.Const.SkillType.Perk;
		this.m.Order = this.Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	function onAdded()
	{
		if (!::Legends.Actives.has(this, ::Legends.Active.SsuNecroInsectBreath))
			::Legends.Actives.grant(this, ::Legends.Active.SsuNecroInsectBreath);
	}

	function onRemoved()
	{
		::Legends.Actives.remove(this, ::Legends.Active.SsuNecroInsectBreath);
	}

});

