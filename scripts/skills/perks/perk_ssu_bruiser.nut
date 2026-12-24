this.perk_ssu_bruiser <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuBruiser);
		this.m.Type = this.Const.SkillType.Perk | this.Const.SkillType.StatusEffect;
	}

	function getStacks()
	{
		local weapon = this.getContainer().getActor().getMainhandItem();
		return weapon == null ? 0 : this.Math.floor(this.Math.min(100, weapon.m.RegularDamageMax) / 3);
	}

	function isHidden()
	{
		return this.getStacks() == 0;
	}

	function getTooltip()
	{
		local stacks = this.getStacks();
		local tooltip = this.skill.getTooltip();
		tooltip.push({
			id = 6,
			type = "text",
			icon = "ui/icons/armor_damage.png",
			text = ::SSU.text(::SSU.Strings.perk_ssu_bruiser.Tooltip1, stacks)
		});
		tooltip.push({
			id = 7,
			type = "text",
			icon = "ui/icons/fatigue.png",
			text = ::SSU.text(::SSU.Strings.perk_ssu_bruiser.Tooltip2, 5 * stacks)
		});
		return tooltip;
	}

	function onUpdate( _properties )
	{
		local stacks = this.getStacks();
		_properties.DamageArmorMult += 0.01 * stacks;
		_properties.FatigueDealtPerHitMult += 0.05 * stacks;
	}
});

