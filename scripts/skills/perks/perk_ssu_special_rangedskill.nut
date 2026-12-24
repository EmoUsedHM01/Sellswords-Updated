this.perk_ssu_special_rangedskill <- this.inherit("scripts/skills/skill", {
	m = {
		KillCount = 0
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuSpecialRangedskill);
		this.m.Type = this.Const.SkillType.Perk | this.Const.SkillType.StatusEffect;
	}

	function getTooltip()
	{
		local tooltip = this.skill.getTooltip();
		tooltip.push({
			id = 6,
			type = "text",
			icon = "ui/icons/chance_to_hit_head.png",
			text = ::SSU.text(::SSU.Strings.perk_ssu_special_rangedskill.Tooltip1, 5 + this.m.KillCount)
		});
		tooltip.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.text(::SSU.Strings.perk_ssu_special_rangedskill.Tooltip2, this.m.KillCount)
		});
		return tooltip;
	}

	function onUpdate( _properties )
	{
		_properties.HitChance[::Const.BodyPart.Head] += 5;
		_properties.HitChance[::Const.BodyPart.Head] += this.m.KillCount;
	}

	function onTargetKilled( _targetEntity, _skill ) 
	{
		local actor = this.getContainer().getActor().get();

		if (_skill.isAttack() && _skill.isRanged()) 
		{
			local entityType = _targetEntity.getType();
			foreach (type in ::SSU.RangedEnemies)
			{
				if (entityType == type) 
				{
					this.m.KillCount += 1;
					break;
				}
			}
		}
	}

	function onSerialize( _out )
	{
		this.skill.onSerialize(_out);
		_out.writeU32(this.m.KillCount);
	}

	function onDeserialize( _in )
	{
		this.skill.onDeserialize(_in);
		this.m.KillCount = _in.readU32();
	}

});
