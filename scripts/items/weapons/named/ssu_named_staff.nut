this.ssu_named_staff <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		this.m.IconLarge = "weapons/melee/ssu_staff_01.png";
		this.m.Icon = "weapons/melee/ssu_staff_01_70x70.png";
		this.m.ID = "weapon.ssu_named_staff";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_named_staff.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_named_staff.Description;
		this.m.IconLarge = "weapons/melee/ssu_staff_01.png";
		this.m.Icon = "weapons/melee/ssu_staff_01_70x70.png";
		this.m.WeaponType = this.Const.Items.WeaponType.Staff | this.Const.Items.WeaponType.MagicStaff;
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded | this.Const.Items.ItemType.Defensive;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "ssu_icon_staff_01";
		this.m.Value = 6666;
		this.m.ShieldDamage = 0;
		this.m.Condition = 120.0;
		this.m.ConditionMax = 120.0;
		this.m.StaminaModifier = -6;
		this.m.RangeMin = 1;
		this.m.RangeMax = 2;
		this.m.RangeIdeal = 2;
		this.m.RegularDamage = 35;
		this.m.RegularDamageMax = 40;
		this.m.ArmorDamageMult = 0.3;
		this.m.DirectDamageMult = 0.9;
		this.randomizeValues();		
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.Bash, function (_skill) {
			_skill.m.Icon = "skills/staff_bash_mystic.png";
			_skill.m.IconDisabled = "skills/staff_bash_mystic_bw.png";
			_skill.m.IsStaffBash = true;
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.KnockOut, function (_skill) {
			_skill.m.Icon = "skills/staff_knock_out_mystic.png";
			_skill.m.IconDisabled = "skills/staff_knock_out_mystic_bw.png";
			_skill.m.IsStaffKnockOut = true;
		}.bindenv(this));
		this.addSkill(this.new("scripts/skills/actives/ssu_staff_sweep"));
		::Legends.Actives.grant(this, ::Legends.Active.Riposte);
	}

});

