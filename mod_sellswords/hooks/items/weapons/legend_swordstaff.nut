::Mod_Sellswords.HooksMod.hook("scripts/items/weapons/legend_swordstaff", function ( q ) {
	
	q.create = @(__original) function()
	{
		__original();

		this.m.Condition = 92.0;
		this.m.ConditionMax = 92.0;
		this.m.RegularDamage = 65;
		this.m.RegularDamageMax = 80;
		this.m.ArmorDamageMult = 1.1;		
		this.m.Value = 2900;
	}

	q.onEquip = @(__original) function()
	{
		this.weapon.onEquip();			
		local prong = ::Legends.Actives.grant(this, ::Legends.Active.Prong);
		::Legends.Actives.grant(this, ::Legends.Active.OverheadStrike, function ( _skill )
		{
			_skill.m.IsIgnoredAsAOO = true;
		});
		::Legends.Actives.grant(this, ::Legends.Active.Spearwall, function ( _skill )
		{
			_skill.m.Icon = "skills/active_124.png";
			_skill.m.IconDisabled = "skills/active_124_sw.png";
			_skill.m.Overlay = "active_124";
			_skill.m.BaseAttackName = prong.getName();
			_skill.setFatigueCost(_skill.getFatigueCostRaw() + 5);
			_skill.m.ActionPointCost = 6;
		});
		
		::Legends.Actives.grant(this, ::Legends.Active.Repel);
	}		
});
