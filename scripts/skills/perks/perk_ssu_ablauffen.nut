this.perk_ssu_ablauffen <- this.inherit("scripts/skills/skill", {
	m = {
		HasMoved = false
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuAblauffen);
	}

	function onTurnStart()
	{
		this.m.HasMoved = false;
	}

	function onMovementFinished()
	{
		if (::Tactical.TurnSequenceBar.isActiveEntity(this.getContainer().getActor()))
			this.m.HasMoved = true;
	}

	function onTurnEnd()
	{
		local actor = this.getContainer().getActor();

		if (this.m.HasMoved || !::SSU.Blade.isHoldingBlade(actor) || this.getContainer().hasSkill("effects.riposte"))
			return;

		this.getContainer().add(::new("scripts/skills/effects/riposte_effect"));
	}

	function onCombatFinished()
	{
		this.m.HasMoved = false;
	}

});
