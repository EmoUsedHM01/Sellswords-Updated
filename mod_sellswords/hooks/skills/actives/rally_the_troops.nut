::Mod_Sellswords.HooksMod.hook("scripts/skills/actives/rally_the_troops", function ( q ) {

	q.onUse = @(__original) function( _user, _targetTile )
	{
		if (!_user.isHiddenToPlayer())
			::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + "!");

		local myTile = _user.getTile();
		local myFaction = _user.getFaction();
		local bravery = this.getBonus();

		foreach (target in ::Tactical.Entities.getAllInstancesAsArray().filter(@(_, _entity) _entity.getID() != _user.getID() && myTile.getDistanceTo(_entity.getTile()) <= 4))
		{
			local charmed = [::Legends.Effects.get(target, ::Legends.Effect.Charmed), ::Legends.Effects.get(target, ::Legends.Effect.LegendInfatuated)];

			if (charmed.filter(@(_, _charm) target.getFaction() != myFaction && _charm != null && ::MSU.isIn("OriginalFaction", _charm.m) && _charm.m.OriginalFaction != myFaction).len() > 0)
				continue;

			if (::Legends.Effects.hasAny(target, ::Legends.Effect.Charmed, ::Legends.Effect.LegendInfatuated) && bravery > ::Math.rand(1, 100))
			{
				::Legends.Effects.remove(target, ::Legends.Effect.Charmed);
				::Legends.Effects.remove(target, ::Legends.Effect.LegendInfatuated);

				if (!target.isHiddenToPlayer())
					::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(target) + " breaks free from the hold of hexe's charm!");
			}

			if (::Legends.Effects.has(target, ::Legends.Effect.Sleeping) && bravery > ::Math.rand(1, 100))
			{
				::Legends.Effects.remove(target, ::Legends.Effect.Sleeping);

				if (!target.isHiddenToPlayer())
					::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(target) + " wakes up!");
			}

			if (!target.isAlliedWith(_user) || ::Legends.Effects.has(target, ::Legends.Effect.Rallied) || target.getMoraleState() >= ::Const.MoraleState.Steady)
				continue;

			local fleeing = target.getMoraleState() == ::Const.MoraleState.Fleeing;
			local change = fleeing ? ::Const.MoraleState.Wavering - ::Const.MoraleState.Fleeing : 1;
			local difficulty = fleeing ? bravery : bravery - target.getTile().getDistanceTo(myTile) * 10;
			local moraleBeforeCheck = target.getMoraleState();
			target.checkMorale(change, difficulty, ::Const.MoraleCheckType.Default, "status_effect_56");

			if (moraleBeforeCheck != target.getMoraleState())
				::Legends.Effects.grant(target, ::Legends.Effect.Rallied);
		}

		::Legends.Effects.grant(this, ::Legends.Effect.Rallied);
		return true;
	}

});
