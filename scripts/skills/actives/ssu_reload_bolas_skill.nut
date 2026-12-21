this.ssu_reload_bolas_skill <- this.inherit("scripts/skills/actives/reload_bolt", {
	m = {},
	function create()
	{
		this.reload_bolt.create();
		this.m.Description = ::SSU.Strings.ssu_reload_bolas_skill.Description;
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
			},
			{
				id = 3,
				type = "text",
				text = this.getCostString()
			}
		];
		local ammo = this.getAmmo();

		if (ammo > 0)
		{
			ret.push({
				id = 4,
				type = "text",
				icon = "ui/icons/ammo.png",
				text = ::SSU.text(::SSU.Strings.ssu_shoot_bolas_skill.Ammo, ammo)
			});
		}
		else
		{
			ret.push({
				id = 4,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::SSU.Strings.ssu_shoot_bolas_skill.NoAmmo
			});
		}

		if (this.getContainer().getActor().isEngagedInMelee())
		{
			ret.push({
				id = 5,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::SSU.Strings.ssu_reload_bolas_skill.Engaged
			});
		}

		return ret;
	}

	function getAmmo()
	{
		return this.getItem().getTotalAmmo();
	}

	function consumeAmmo()
	{
	}

});
