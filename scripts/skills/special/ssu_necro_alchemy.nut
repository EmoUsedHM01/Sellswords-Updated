// hidden flag that lets the company brew the Zombie and Skeleton potions, every bro of an undead origin has it
this.ssu_necro_alchemy <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "special.ssu_necro_alchemy";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_necro_alchemy.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_necro_alchemy.Description;
		this.m.Icon = "ui/perks/ssu_necro_summon_skeleton.png";
		this.m.IconDisabled = "ui/perks/ssu_necro_summon_skeleton_bw.png";
		this.m.Type = ::Const.SkillType.Special;
		this.m.Order = ::Const.SkillOrder.Last;
		this.m.IsActive = false;
		this.m.IsHidden = true;
		this.m.IsSerialized = true;
	}
});
