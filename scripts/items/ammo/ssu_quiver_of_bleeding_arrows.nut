this.ssu_quiver_of_bleeding_arrows <- this.inherit("scripts/items/ammo/ammo", {
	m = {},
	function create()
	{
		this.ammo.create();
		this.m.ID = "ammo.arrows";
		this.m.Name = ::SSU.Strings.ssu_quiver_of_bleeding_arrows.Name;
		this.m.Description = ::SSU.Strings.ssu_quiver_of_bleeding_arrows.Description;
		this.m.Icon = "ammo/ssu_quiver_bleed.png";
		this.m.IconEmpty = "ammo/ssu_quiver_bleed_empty.png";
		this.m.SlotType = this.Const.ItemSlot.Ammo;
		this.m.ItemType = this.Const.Items.ItemType.Ammo;
		this.m.AmmoType = this.Const.Items.AmmoType.Arrows;
		this.m.ShowOnCharacter = true;
		this.m.ShowQuiver = true;
		this.m.Sprite = "bust_quiver_01";
		this.m.Value = 1000;
		this.m.Ammo = 10;
		this.m.AmmoMax = 10;
		this.m.AmmoCost = 2;
		this.m.IsDroppedAsLoot = true;
		this.m.AddGenericSkill = true;
	}

	function getTooltip()
	{
		local result = [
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

		if (this.getIconLarge() != null)
		{
			result.push({
				id = 3,
				type = "image",
				image = this.getIconLarge(),
				isLarge = true
			});
		}
		else
		{
			result.push({
				id = 3,
				type = "image",
				image = this.getIcon()
			});
		}

		result.push({
			id = 66,
			type = "text",
			text = this.getValueString()
		});

		if (this.m.Ammo != 0)
		{
			result.push({
				id = 6,
				type = "text",
				icon = "ui/icons/ammo.png",
				text = ::SSU.text(::SSU.Strings.ssu_quiver_of_bleeding_arrows.Tooltip1, this.m.Ammo)
			});
		}
		else
		{
			result.push({
				id = 6,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::SSU.Strings.ssu_quiver_of_bleeding_arrows.Tooltip2
			});
		}

		result.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.ssu_quiver_of_bleeding_arrows.Tooltip3
		});

		result.push({
			id = 8,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.ssu_quiver_of_bleeding_arrows.Tooltip4
		});

		return result;
	}

	function onEquip()
	{
		this.ammo.onEquip();
		this.getContainer().getActor().getSkills().add(this.new("scripts/skills/effects/ssu_bleeding_arrows_effect"));
	}

	function onUnequip()
	{
		this.ammo.onUnequip();
		this.getContainer().getActor().getSkills().removeByID("effects.ssu_bleeding_arrows");
	}

});

