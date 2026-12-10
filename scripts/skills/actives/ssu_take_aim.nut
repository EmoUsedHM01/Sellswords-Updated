this.ssu_take_aim <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "actives.ssu_take_aim";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_take_aim.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_take_aim.Description;
		this.m.Icon = "skills/ssu_take_aim.png";
		this.m.IconDisabled = "skills/ssu_take_aim_sw.png";
		this.m.Overlay = "ssu_take_aim";
		this.m.SoundOnUse = [
			"sounds/combat/aimed_shot_01.wav",
			"sounds/combat/aimed_shot_02.wav",
			"sounds/combat/aimed_shot_03.wav"
		];
		this.m.Type = this.Const.SkillType.Active;
		this.m.Order = this.Const.SkillOrder.NonTargeted;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = false;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.ActionPointCost = 2;
		this.m.FatigueCost = 10;
		this.m.MinRange = 0;
		this.m.MaxRange = 0;
	}

	function hasFirearm()
	{
		return ::Mod_Sellswords.Firearms.hasFirearm(this.getContainer().getActor());
	}

	function getTooltip()
	{
		local ret = [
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
				id = 3,
				type = "text",
				text = this.getCostString()
			}
		];

		foreach (i, text in ::Mod_Sellswords.Strings.ssu_take_aim.Bonuses)
		{
			ret.push({
				id = 6 + i,
				type = "text",
				icon = "ui/icons/special.png",
				text = text
			});
		}

		if (!this.hasFirearm())
		{
			ret.push({
				id = 20,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::Mod_Sellswords.Strings.ssu_take_aim.NeedsFirearm
			});
		}

		return ret;
	}

	// the AI only takes aim with a loaded gun, nobody in reach and most of its turn spent
	function isWorthItForAI()
	{
		local actor = this.getContainer().getActor();
		local agent = actor.getAIAgent();

		local main = actor.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand);

		if (agent == null || actor.getActionPoints() > 4 || !::Mod_Sellswords.Firearms.isFirearm(main) || !main.isLoaded())
			return false;

		local range = 0;

		foreach (skill in actor.getSkills().getAllSkillsOfType(this.Const.SkillType.Active))
		{
			if (::Mod_Sellswords.Firearms.isSkill(skill))
				range = this.Math.max(range, skill.getMaxRange());
		}

		local myTile = actor.getTile();

		foreach (opponent in agent.getKnownOpponents())
		{
			if (!::Legends.S.isEntityNullOrDead(opponent.Actor) && opponent.Actor.getTile().getDistanceTo(myTile) <= range)
				return false;
		}

		return true;
	}

	function isUsable()
	{
		local actor = this.getContainer().getActor();

		if (!this.skill.isUsable() || !this.hasFirearm() || ::Mod_Sellswords.Firearms.hasTakeAim(actor))
			return false;

		return actor.isPlayerControlled() || this.isWorthItForAI();
	}

	function onUpdate( _properties )
	{
		this.m.IsHidden = !this.hasFirearm();
	}

	function onUse( _user, _targetTile )
	{
		local canWait = _user.isPlayerControlled() && this.Tactical.TurnSequenceBar.canEntityWait(_user);
		local effect = this.new("scripts/skills/effects/ssu_take_aim_effect");
		// the turn ends right away when waiting is no longer possible, the aim has to outlast that
		effect.m.IsSkippingTurnEnd = !canWait;
		this.getContainer().add(effect);

		if (!_user.isHiddenToPlayer())
			this.Tactical.EventLog.log(::Mod_Sellswords.text(::Mod_Sellswords.Strings.ssu_take_aim.Log, this.Const.UI.getColorizedEntityName(_user)));

		if (_user.isPlayerControlled())
		{
			if (canWait)
				this.Tactical.TurnSequenceBar.entityWaitTurn(_user);
			else
				_user.m.IsTurnDone = true;

			this.Tactical.State.updateCurrentEntity();
		}
		else
		{
			_user.setActionPoints(0);
		}

		return true;
	}

});
