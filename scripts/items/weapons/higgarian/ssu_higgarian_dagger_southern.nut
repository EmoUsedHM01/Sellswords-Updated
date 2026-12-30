this.ssu_higgarian_dagger_southern <- this.inherit("scripts/items/weapons/oriental/qatal_dagger", {
	m = {},
	function create()
	{
		this.qatal_dagger.create();
		this.m.ID = "weapon.ssu_higgarian_dagger_southern";
		this.m.Name = ::SSU.text(::SSU.Strings.ssu_higgarian_weapon.Name, this.m.Name);
		this.m.Description = ::SSU.text(::SSU.Strings.ssu_higgarian_weapon.Description, this.m.Description);
		this.m.Value *= 2;
		this.m.IsIndestructible = true;
		this.m.IsDroppedAsLoot = true;
		this.m.Condition = 1.0;
		this.m.ConditionMax = 1.0;
		this.updateVariant();
	}

	function updateVariant()
	{
		this.m.Icon = "weapons/melee/ssu_higgarian_dagger_southern_70x70.png";
		this.m.IconLarge = "weapons/melee/ssu_higgarian_dagger_southern.png";
		this.m.ArmamentIcon = "ssu_higgarian_dagger_southern";
	}

	function getTooltip()
	{
		local ret = this.qatal_dagger.getTooltip();
		ret.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.ssu_higgarian_weapon.Tooltip1
		});
		ret.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.Strings.ssu_higgarian_weapon.Tooltip2
		});
		return ret;
	}

	function onEquip()
	{
		this.qatal_dagger.onEquip();
		::Legends.Effects.grant(this, ::Legends.Effect.SsuHiggarianWeapon);
	}

});
