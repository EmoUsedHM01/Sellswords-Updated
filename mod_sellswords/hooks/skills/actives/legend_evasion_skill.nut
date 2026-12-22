::SSU.HooksMod.hook("scripts/skills/actives/legend_evasion_skill", function ( q ) {

	q.create = @(__original) function()
	{
		__original();

		this.m.ActionPointCost = 4;
		this.m.FatigueCost = 30;
	}

	q.onAfterUpdate <- function ( _properties )
	{
		this.m.FatigueCostMult = _properties.IsFleetfooted ? 0.5 : 1.0;

		if (this.getContainer().hasSkill("effects.goblin_grunt_potion") || ::Legends.Effects.has(this, ::Legends.Effect.SsuSequenceGoblin))
		{
			this.m.ActionPointCost = 3;
		}
	};
});
