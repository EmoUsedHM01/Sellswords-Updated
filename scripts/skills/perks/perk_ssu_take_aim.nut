this.perk_ssu_take_aim <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "perk.ssu_take_aim";
		this.m.Name = this.Const.Strings.PerkName.SsuTakeAim;
		this.m.Description = this.Const.Strings.PerkDescription.SsuTakeAim;
		this.m.Icon = "ui/perks/ssu_take_aim.png";
		this.m.Type = this.Const.SkillType.Perk;
		this.m.Order = this.Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	function onAdded()
	{
		if (!this.getContainer().hasSkill("actives.ssu_take_aim"))
			this.getContainer().add(this.new("scripts/skills/actives/ssu_take_aim"));
	}

	function onRemoved()
	{
		this.getContainer().removeByID("actives.ssu_take_aim");
	}

});
