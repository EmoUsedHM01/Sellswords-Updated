this.ssu_kriegsmesser <- this.inherit("scripts/items/weapons/weapon", {
	m = {
		StunChance = 0
	},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.ssu_kriegsmesser";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_kriegsmesser.Name1;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_kriegsmesser.Description;
		this.m.IconLarge = "weapons/melee/ssu_kriegsmesser.png";
		this.m.Icon = "weapons/melee/ssu_kriegsmesser_70x70.png";
		this.m.WeaponType = this.Const.Items.WeaponType.Sword;
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.IsAoE = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "ssu_kriegsmesser";
		this.m.Value = 2200;
		this.m.Condition = 68.0;
		this.m.ConditionMax = 68.0;
		this.m.StaminaModifier = -12;
		this.m.RegularDamage = 75;
		this.m.RegularDamageMax = 90;
		this.m.ArmorDamageMult = 0.90;
		this.m.DirectDamageMult = 0.3;
		this.m.ChanceToHitHead = 10;
	}

	function onEquip()
	{
		this.weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.OverheadStrike, function ( _skill )
		{
			_skill.setStunChance(this.m.StunChance);
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.Slash, function ( _skill )
		{
			_skill.m.isBunt = true;
			_skill.m.Name = ::Mod_Sellswords.Strings.ssu_kriegsmesser.Name2;
			_skill.m.Icon = "skills/ssu_active_bunt.png";
			_skill.m.IconDisabled = "skills/ssu_active_bunt_sw.png";
			_skill.m.FatigueCost = 13;
			_skill.m.DirectDamageMult = this.m.DirectDamageMult;
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.Split);
		::Legends.Actives.grant(this, ::Legends.Active.LegendHalfsword, function ( _skill ) {
			_skill.m.IsGreatHalfsword = true;
		});
		::Legends.Actives.grant(this, ::Legends.Active.Hammer, function ( _skill ) {
			_skill.m.IsMordhau = true;
			_skill.m.IsGreatMordhau = true;
		});
	}

});