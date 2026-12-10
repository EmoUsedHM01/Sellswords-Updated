this.perk_ssu_mastery_firearm <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "perk.ssu_mastery_firearm";
		this.m.Name = this.Const.Strings.PerkName.SsuMasteryFirearm;
		this.m.Description = this.Const.Strings.PerkDescription.SsuMasteryFirearm;
		this.m.Icon = "ui/perks/ssu_mastery_firearm.png";
		this.m.Type = this.Const.SkillType.Perk;
		this.m.Order = this.Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	function onUpdate( _properties )
	{
		_properties.Vision += 1;
		_properties.IsSpecializedInFirearms = true;
	}

});
