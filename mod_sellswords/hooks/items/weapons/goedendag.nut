::Mod_Sellswords.HooksMod.hook("scripts/items/weapons/goedendag", function ( q ) {
	
	q.create = @(__original) function()
	{
		__original();

		this.m.ArmorDamageMult = 1.0;
		this.m.DirectDamageMult = 0.3;
	}

	q.onEquip = @(__original) function()
	{
		__original();

		::Mod_Sellswords.HookHelper.hookSpecificItemSkill.call(this, "actives.thrust", function(_skill) {
			_skill.m.DirectDamageMult = this.m.DirectDamageMult;
		});
		
		::Legends.Actives.grant(this, ::Legends.Active.Bash, function ( _skill )
		{
			_skill.m.Icon = "skills/active_02.png";
			_skill.m.IconDisabled = "skills/active_02_sw.png";
			_skill.m.Overlay = "active_02";
			_skill.setFatigueCost(15);
			_skill.m.ActionPointCost = 6;
		});
	}
});
