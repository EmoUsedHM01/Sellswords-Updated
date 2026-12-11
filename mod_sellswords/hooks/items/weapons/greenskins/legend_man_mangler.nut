::Mod_Sellswords.HooksMod.hook("scripts/items/weapons/greenskins/legend_man_mangler", function ( q ) {
	
	q.create = @(__original) function()
	{
		__original();

		this.m.StunChance = 15;
		this.m.RegularDamage = 80;
		this.m.RegularDamageMax = 100;
		this.m.ArmorDamageMult = 1;
		this.m.DirectDamageMult = 0.25;			
		this.m.ChanceToHitHead = 10;
		this.m.FatigueOnSkillUse = 5;
	}

	q.onEquip = @(__original) function()
	{
		this.weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.OverheadStrike, function ( _skill )
		{
			_skill.setStunChance(this.m.StunChance);
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.Slash, function ( _skill )
		{
			_skill.m.Name = ::Mod_Sellswords.Strings.legend_man_mangler.Name;		
			_skill.m.isBunt = true;			
			_skill.m.Icon = "skills/ssu_active_bunt.png";
			_skill.m.IconDisabled = "skills/ssu_active_bunt_sw.png";		
			_skill.m.Overlay = "ssu_bunt";
			_skill.m.FatigueCost = 13;	
			_skill.m.DirectDamageMult = this.m.DirectDamageMult;		
		}.bindenv(this));
		::Legends.Actives.grant(this, ::Legends.Active.SplitShield);
	}
});
