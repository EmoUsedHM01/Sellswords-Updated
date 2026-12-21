::SSU.HooksMod.hook("scripts/skills/racial/ghost_racial", function( q ) {

	q.create = @(__original) function()
	{
		__original();
		this.m.Description = ::SSU.Strings.ghost_racial.Description;
		this.m.Icon = "ui/racial/ssu_racial_ghost.png";
		this.m.IconMini = "racial_ghost_mini"
	}
	
	q.getTooltip <- function()
	{
		return [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::SSU.Strings.ghost_racial.Tooltip1
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/miniboss.png",
				text = ::SSU.Strings.ghost_racial.Tooltip2
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/fatigue.png",
				text = ::SSU.Strings.ghost_racial.Tooltip3
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/morale.png",
				text = ::SSU.Strings.ghost_racial.Tooltip4
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/xp_received.png",
				text = ::SSU.Strings.ghost_racial.Tooltip5
			}
		];
	}
	
	q.onAdded = @(__original) function()
	{
		__original();
		local actor = this.getContainer().getActor();
		if (!actor.isPlayerControlled())
		{
			return;
		}
		
		this.m.Type = this.Const.SkillType.Racial | this.Const.SkillType.StatusEffect;
		this.m.Order = this.Const.SkillOrder.First + 1;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}
	
	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		local actor = this.getContainer().getActor();
		if (!actor.isPlayerControlled())
		{
			return;
		}

		_properties.IsImmuneToKnockBackAndGrab = true;
		_properties.IsImmuneToStun = true;
		_properties.IsImmuneToRoot = true;
		_properties.IsImmuneToDisarm = true;
		_properties.IsMovable = false;
		_properties.MoraleCheckBraveryMult[this.Const.MoraleCheckType.MentalAttack] *= 1000.0;
		_properties.Hitpoints = 1;
		_properties.RangedDefense = 999;
		_properties.XPGainMult *= 0.5;

		actor.m.ActionPointCosts = this.Const.LegendFlightMovementAPCost;
		actor.m.FatigueCosts = this.Const.LegendFlightMovementFatigueCost;
		actor.m.LevelActionPointCost = 0;
	}

});