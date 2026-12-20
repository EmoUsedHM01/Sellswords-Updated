::SSU.HooksMod.hook("scripts/items/weapons/named/legend_named_infantry_axe", function ( q ) {

	::SSU.HookHelper.hookNamedItemToChangeStats(q, function() {
		this.m.ShieldDamage = 40;
		this.m.Condition = 72.0;
		this.m.ConditionMax = 72.0;
		this.m.ArmorDamageMult = 1.2;
	});

	q.onEquip = @(__original) function()
	{
		__original();

		::SSU.HookHelper.hookSpecificItemSkill.call(this, "actives.chop", function(_skill) {
			_skill.m.DirectDamageMult = this.m.DirectDamageMult;
			_skill.m.infantry = true;
		});

		::SSU.HookHelper.hookSpecificItemSkill.call(this, "actives.split_man", function(_skill) {
			_skill.m.DirectDamageMult = this.m.DirectDamageMult;
			_skill.m.infantry = 1;
		});
	}

});
