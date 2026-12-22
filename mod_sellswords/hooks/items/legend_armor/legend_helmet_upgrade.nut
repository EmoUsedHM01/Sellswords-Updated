::SSU.HooksMod.hook("scripts/items/legend_helmets/legend_helmet_upgrade", function ( q ) {

	q.m.InitiativeModifier <- 0;

	q.getInitiativeModifier <- function()
	{
		return this.m.InitiativeModifier;
	}

	q.onUpdateProperties = @(__original) function(_properties)
	{
		__original(_properties);
		if (this.getInitiativeModifier() != 0) _properties.Initiative += this.getInitiativeModifier();
	}

});