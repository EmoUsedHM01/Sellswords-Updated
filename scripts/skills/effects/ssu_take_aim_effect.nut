this.ssu_take_aim_effect <- this.inherit("scripts/skills/skill", {
	m = {
		IsSkippingTurnEnd = false
	},
	function create()
	{
		this.m.ID = "effects.ssu_take_aim";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_take_aim_effect.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_take_aim_effect.Description;
		this.m.Icon = "ui/perks/ssu_take_aim.png";
		this.m.IconMini = "ssu_take_aim_mini";
		this.m.Overlay = "ssu_take_aim";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsRemovedAfterBattle = true;
	}

	function getTooltip()
	{
		local ret = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			}
		];

		foreach (i, text in ::Mod_Sellswords.Strings.ssu_take_aim.Bonuses)
		{
			ret.push({
				id = 6 + i,
				type = "text",
				icon = "ui/icons/special.png",
				text = text
			});
		}

		return ret;
	}

	function onTurnStart()
	{
		this.m.IsSkippingTurnEnd = false;
	}

	function onTurnEnd()
	{
		if (this.m.IsSkippingTurnEnd)
			return;

		this.removeSelf();
	}

});
