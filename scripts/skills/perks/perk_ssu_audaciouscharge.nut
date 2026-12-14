this.perk_ssu_audaciouscharge <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "perk.ssu_audaciouscharge";
		this.m.Name = this.Const.Strings.PerkName.SsuAudaciouscharge;
		this.m.Description = this.Const.Strings.PerkDescription.SsuAudaciouscharge;
		this.m.Icon = "ui/perks/ssu_audaciouscharge.png";
		this.m.Type = this.Const.SkillType.Perk;
		this.m.Order = this.Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	function onAdded()
	{
		if (!this.m.Container.hasSkill("actives.ssu_charge"))
			this.m.Container.add(this.new("scripts/skills/actives/ssu_charge"));
	}

	function onRemoved()
	{
		this.m.Container.removeByID("actives.ssu_charge");
	}

	function onSerialize( _out )
	{
		this.skill.onSerialize(_out);
	}

	function onDeserialize( _in )
	{
		this.skill.onDeserialize(_in);
	}	

});