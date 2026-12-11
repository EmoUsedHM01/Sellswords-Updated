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

	function isWorthItForAI()
	{
		local actor = this.getContainer().getActor();
		local main = actor.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand);

		if (actor.getAIAgent() == null || !::Mod_Sellswords.Firearms.isFirearm(main) || !actor.isPlacedOnMap())
			return false;

		if (actor.getTile().hasZoneOfControlOtherThan(actor.getAlliedFactions()))
			return false;

		local fire = 0;

		foreach (skill in actor.getSkills().getAllSkillsOfType(this.Const.SkillType.Active))
		{
			if (::Mod_Sellswords.Firearms.isSkill(skill) && !skill.isHidden() && (fire == 0 || skill.getActionPointCost() < fire))
				fire = skill.getActionPointCost();
		}

		if (fire == 0)
			return false;

		if (main.isLoaded())
			return actor.getActionPoints() < fire;

		local reload = actor.getSkills().getSkillByID("actives.reload_handgonne");

		if (reload == null)
			return false;

		local cost = reload.getActionPointCost();
		return actor.getActionPoints() < cost && cost + fire <= actor.getActionPointsMax();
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
