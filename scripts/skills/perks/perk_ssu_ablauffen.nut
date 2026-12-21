this.perk_ssu_ablauffen <- this.inherit("scripts/skills/skill", {
	m = {
		HasMoved = false,
		StartTile = null
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuAblauffen);
	}

	function onTurnStart()
	{
		local actor = this.getContainer().getActor();
		this.m.StartTile = actor.isPlacedOnMap() ? actor.getTile().ID : null;
		this.m.HasMoved = false;
	}

	function onMovementStarted( _tile, _numTiles )
	{
		this.m.HasMoved = true;
	}

	function onMovementStep( _tile, _levelDifference )
	{
		this.m.HasMoved = true;
	}

	function onMovementFinished( _tile = null )
	{
		this.m.HasMoved = true;
	}

	function onTurnEnd()
	{
		local actor = this.getContainer().getActor();

		if (this.m.HasMoved || this.m.StartTile == null || !actor.isPlacedOnMap() || actor.getTile().ID != this.m.StartTile)
			return;

		if (!::SSU.Blade.isHoldingBlade(actor) || this.getContainer().hasSkill("effects.riposte"))
			return;

		this.getContainer().add(::new("scripts/skills/effects/riposte_effect"));
	}

	function onCombatFinished()
	{
		this.m.StartTile = null;
		this.m.HasMoved = false;
	}

});
