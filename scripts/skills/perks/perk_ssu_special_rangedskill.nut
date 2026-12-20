this.perk_ssu_special_rangedskill <- this.inherit("scripts/skills/skill", {
	m = {
		KillCount = 0
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuSpecialRangedskill);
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
