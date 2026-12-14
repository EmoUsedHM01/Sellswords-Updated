::Mod_Sellswords.AutoLevelUp <- {
	Penalty = 1,
	Flag = "SsuAutoLevel"
};

::Mod_Sellswords.AutoLevelUp.isActive <- function( _bro )
{
	if (typeof _bro == "instance")
		_bro = _bro.get();

	return ::Mod_Sellswords.AutoLevel && !::isKindOf(_bro, "ssu_necro_ghost_player");
}

::Mod_Sellswords.AutoLevelUp.roll <- function( _bro, _attribute )
{
	local talent = _bro.m.Talents[_attribute];
	local range = ::Const.AttributesLevelUp[_attribute];
	local value = ::Math.rand(range.Min + (talent == 3 ? 2 : talent), range.Max + (talent == 3 ? 1 : 0));
	return ::Math.max(0, value - this.Penalty);
}

::Mod_Sellswords.AutoLevelUp.fill <- function( _bro, _amount, _maxOnly )
{
	if (_bro.m.Attributes.len() == 0)
	{
		_bro.m.Attributes.resize(::Const.Attributes.COUNT);

		for (local i = 0; i != ::Const.Attributes.COUNT; ++i)
			_bro.m.Attributes[i] = [];
	}

	for (local i = 0; i != ::Const.Attributes.COUNT; ++i)
	{
		for (local j = 0; j < _amount; ++j)
		{
			local value = _maxOnly ? ::Math.max(0, ::Const.AttributesLevelUp[i].Max - this.Penalty) : this.roll(_bro, i);
			_bro.m.Attributes[i].insert(0, value);
		}
	}
}

::Mod_Sellswords.AutoLevelUp.sync <- function( _bro )
{
	local flags = _bro.getFlags();
	local isActive = this.isActive(_bro);

	if (flags.has(this.Flag) == isActive)
		return;

	if (isActive)
		flags.add(this.Flag);
	else
		flags.remove(this.Flag);

	local stored = _bro.m.Attributes;

	if (stored.len() == 0)
		return;

	local normal = 0;
	local veteran = 0;

	for (local level = 0; level < stored[0].len(); ++level)
	{
		local isVeteran = true;

		foreach (values in stored)
		{
			if (values[level] != 1)
				isVeteran = false;
		}

		if (isVeteran)
			++veteran;
		else
			++normal;
	}

	_bro.m.Attributes = [];
	_bro.fillAttributeLevelUpValues(normal);
	_bro.fillAttributeLevelUpValues(veteran, false, true);
}

local getStatPotential = ::Legends.Player.getStatPotential;
::Legends.Player.getStatPotential = function( _bro, _attribute )
{
	local ret = getStatPotential(_bro, _attribute);
	local auto = ::Mod_Sellswords.AutoLevelUp;

	if (!auto.isActive(_bro))
		return ret;

	local penalty = auto.Penalty * ::Math.max(12 - _bro.getLevel() + _bro.getLevelUps(), 0);
	ret.min -= penalty;
	ret.max -= penalty;
	ret.avg = (ret.min + ret.max) / 2;
	return ret;
}
