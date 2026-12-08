this.ssu_bolstered_effect <- this.inherit("scripts/skills/skill", {
	m = {
		crFactor = 0.08,
		crBonus = 0,
		BlockBonus = 0,
		IsCombatStarted = false
	},
	
	function create()
	{
		this.m.ID = "effects.ssu_bolstered";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_bolstered_effect.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_bolstered_effect.Description;
		this.m.Icon = "ui/perks/ssu_totalcover.png";
		this.m.IconMini = "ssu_totalcover_mini";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.IsActive = false;
		this.m.IsHidden = false;
		this.m.IsStacking = false;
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
			}
		];

		if (this.m.crBonus > 0)
		{
			ret.push({
				id = 10,
				type = "text",
				icon = "ui/icons/initiative.png",
				text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.ssu_bolstered_effect.Tooltip1, this.m.crBonus)
			});
			ret.push({
				id = 12,
				type = "text",
				icon = "ui/icons/melee_defense.png",
				text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.ssu_bolstered_effect.Tooltip2, this.m.crBonus)
			});
			ret.push({
				id = 13,
				type = "text",
				icon = "ui/icons/ranged_defense.png",
				text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.ssu_bolstered_effect.Tooltip3, this.m.crBonus)
			});
		}

		if (this.m.BlockBonus > 0)
		{
			ret.push({
				id = 14,
				type = "text",
				icon = "ui/icons/block.png",
				text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.ssu_bolstered_effect.Tooltip4, this.m.BlockBonus)
			});
		}

		return ret;
	}

	function isHidden()
	{
		return (this.m.crBonus == 0 && this.m.BlockBonus == 0) || this.getContainer().getActor().getMoraleState() == this.Const.MoraleState.Ignore || this.getContainer().getActor().getMoraleState() == this.Const.MoraleState.Fleeing;
	}

	function onUpdate( _properties )
	{
		this.m.crBonus = 0;
		this.m.BlockBonus = 0;

		if (this.m.IsCombatStarted == false)
		{
			return;
		}

		local actor = this.getContainer().getActor();

		if (!actor.isPlacedOnMap() || actor.getMoraleState() == this.Const.MoraleState.Ignore || actor.getMoraleState() == this.Const.MoraleState.Fleeing)
		{
			return;
		}

		local allyDefense = 0;
		local allyBlock = 0;
		if (::Tactical.isActive())
		{
			local adjacentAllies = ::Tactical.Entities.getFactionActors(actor.getFaction(), actor.getTile(), 1);
			foreach (ally in adjacentAllies)
			{
				if (!ally.hasZoneOfControl() || ally.getID() == actor.getID())
				{
					continue;
				}

				local crallyPerk = ally.getSkills().getSkillByID("perk.ssu_guardian");
				if (crallyPerk != null && crallyPerk.isInEffect())
				{
					allyDefense += this.Math.max(0, ally.getCurrentProperties().getMeleeDefense());
					allyDefense += this.Math.max(0, ally.getCurrentProperties().getRangedDefense());
				}

				// Total Cover, only the highest one counts
				local cover = ally.getSkills().getSkillByID("perk.ssu_totalcover");
				if (cover != null && cover.isInEffect())
				{
					allyBlock = this.Math.max(allyBlock, cover.getSharedBlock());
				}
			}
		}		

		if (allyDefense > 0)
		{
			this.m.crBonus = this.Math.floor(allyDefense * this.m.crFactor);
			_properties.Initiative += this.m.crBonus;
			_properties.MeleeDefense += this.m.crBonus;
			_properties.RangedDefense += this.m.crBonus;
		}

		if (allyBlock > 0)
		{
			this.m.BlockBonus = allyBlock;
			_properties.Block += allyBlock;
		}
	}

	function onCombatStarted()
	{
		this.m.IsCombatStarted = true;
	}

	function onCombatFinished()
	{
		this.skill.onCombatFinished();
		this.m.IsCombatStarted = false;
	}
});
