this.perk_ssu_armor_mastery_light <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "perk.ssu_armor_mastery_light";
		this.m.Name = this.Const.Strings.PerkName.SsuArmorMasteryLight;
		this.m.Description = this.Const.Strings.PerkDescription.SsuArmorMasteryLight;
		this.m.Icon = "ui/perks/ssu_armor_mastery_light.png";
		this.m.Type = this.Const.SkillType.Perk | this.Const.SkillType.StatusEffect;
		this.m.Order = this.Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	function isHidden()
	{
		local fm = this.Math.floor(this.getChance() * 100);
		return fm >= 100;
	}

	function getTooltip()
	{
		local fm = this.Math.round(this.getChance() * 100);
		local tooltip = this.skill.getTooltip();

		if (fm < 100)
		{
			tooltip.push({
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.perk_ssu_armor_mastery_light.Tooltip1, fm)
			});
		}
		else
		{
			tooltip.push({
				id = 6,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::Mod_Sellswords.Strings.perk_ssu_armor_mastery_light.Tooltip2
			});
		}

		return tooltip;
	}

	function getChance()
	{
		local armorFat = this.getContainer().getActor().getItems().getStaminaModifier([::Const.ItemSlot.Body, ::Const.ItemSlot.Head]);
		local over = this.Math.max(0, armorFat * -1 - 15);

		if (over >= 5)
			return 1.0;

		return 0.75 + 0.25 * this.Math.pow(over / 5.0, 1.23);
	}

	function onUpdate(_properties)
	{
		local chance = this.getChance();
		_properties.FatigueEffectMult *= chance;
	}

});