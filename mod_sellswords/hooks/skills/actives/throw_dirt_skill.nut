::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/throw_dirt_skill", function ( q ) {

	q.create = @(__original) function()
	{
		__original();
		this.m.Description = ::Mod_Sellswords.Strings.throw_dirt_skill.Description;
		this.m.Icon = "skills/active_215.png";
		this.m.IconDisabled = "skills/active_215_sw.png";
		this.m.IsUsingHitchance = false;
	};
	
	q.isUsable = @( __original ) function()
	{
		return this.skill.isUsable();
	};
	
	// Throw Dirt stays usable more than once per battle
	q.onUse = @( __original ) function( _user, _targetTile )
	{
		local ret = __original(_user, _targetTile);
		::Legends.Effects.remove(_user, ::Legends.Effect.LegendThrewSand);
		return ret;
	}
});
