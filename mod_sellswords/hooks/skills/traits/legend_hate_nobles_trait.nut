::SSU.HooksMod.hook("scripts/skills/traits/legend_hate_nobles_trait", function ( q ) {

	q.onUpdate = @(__original) function( _properties )
	{
		if (("State" in ::World) && ::World.State != null && ::World.Assets.getOrigin() != null && ::World.Assets.getOrigin().getID() == "scenario.militia")
			_properties.DailyWageMult *= 0.5;

		__original(_properties);
	}

});
