::SSU.HookHelper <- 
{
	hookNamedItemToChangeStats = function ( _object , _function )
	{
		local hookFunction = _function;
		_object.create = @(__original) function()
		{
			this.m.IsAllowedRandomizeValues = false;

			__original();

			this.m.IsAllowedRandomizeValues = true;

			hookFunction.call(this);

			this.randomizeValues();
		}
	},

	hookSpecificItemSkill = function( _id, _function )
	{
		foreach (_skill in this.m.SkillPtrs)
		{
			if (_skill.getID() != _id) continue;
			
			// make sure the changes are applied and save properly
			_skill.hardReset(["Container"]);
			_function.call(this, _skill);
			_skill.saveBaseValues();
			break;
		}
	},

	getOptionInEventScreen = function( _text, _screen )
	{
		foreach (option in _screen.Options)
		{
			if (option.Text == _text)
			{
				return option;
			}
		}

		return null;
	}

	addHoundBonuses = function ( _actor, _entity )
	{
		local houndeffect = ::new("scripts/skills/effects/ssu_houndmaster_effect");

		if (::Legends.Perks.has(_actor, ::Legends.Perk.LegendDogWhisperer))
		{
			_entity.getSkills().add(::new("scripts/skills/perks/perk_ssu_special_fatigue"));
		}

		if (::Legends.Professions.has(_actor, ::Legends.Profession.LegendDogBreeder))
		{
			::Legends.Perks.grant(_entity, ::Legends.Perk.FastAdaption);
			::Legends.Perks.grant(_entity, ::Legends.Perk.SsuBackswing);
			houndeffect.m.dogbreeder = true;
		}

		if (::Legends.Perks.has(_actor, ::Legends.Perk.LegendDogHandling))
		{
			::Legends.Perks.grant(_entity, ::Legends.Perk.Overwhelm);
			houndeffect.m.doghandling = true;
		}

		if (::Legends.Perks.has(_actor, ::Legends.Perk.LegendPackLeader))
		{
			::Legends.Perks.grant(_entity, ::Legends.Perk.LegendAssuredConquest);
			houndeffect.m.packleader = true;
		}

		_entity.getSkills().add(houndeffect);
	},

	addTreeOfEquippedWeapon = function( _actor, _maxTier = 7 )
	{
		local weapon = _actor.getMainhandItem();

		if (weapon == null)
		{
			return;
		}

		local trees = [];

		if (weapon.isWeaponType(::Const.Items.WeaponType.Axe))
		{
			trees.push(::Const.Perks.AxeTree);
		}
		if (weapon.isWeaponType(::Const.Items.WeaponType.Bow))
		{
			trees.push(::Const.Perks.BowTree);
		}
		if (weapon.isWeaponType(this.Const.Items.WeaponType.Cleaver))
		{
			trees.push(::Const.Perks.CleaverTree);
		}
		if (weapon.isWeaponType(::Const.Items.WeaponType.Crossbow))
		{
			trees.push(::Const.Perks.CrossbowTree);
		}
		if (weapon.isWeaponType(::Const.Items.WeaponType.Dagger))
		{
			trees.push(::Const.Perks.DaggerTree);
		}
		if (weapon.isWeaponType(::Const.Items.WeaponType.Flail))
		{
			trees.push(::Const.Perks.FlailTree);
		}
		if (weapon.isWeaponType(::Const.Items.WeaponType.Hammer))
		{
			trees.push(::Const.Perks.HammerTree);
		}
		if (weapon.isWeaponType(::Const.Items.WeaponType.Mace))
		{
			trees.push(::Const.Perks.MaceTree);
		}
		if (weapon.isWeaponType(::Const.Items.WeaponType.Polearm))
		{
			trees.push(::Const.Perks.PolearmTree);
		}
		if (weapon.isWeaponType(::Const.Items.WeaponType.Sling))
		{
			trees.push(::Const.Perks.SlingTree);
		}
		if (weapon.isWeaponType(::Const.Items.WeaponType.Spear))
		{
			trees.push(::Const.Perks.SpearTree);
		}
		if (weapon.isWeaponType(::Const.Items.WeaponType.Sword))
		{
			trees.push(::Const.Perks.SwordTree);
		}
		if (weapon.isWeaponType(::Const.Items.WeaponType.Throwing))
		{
			trees.push(::Const.Perks.ThrowingTree);
		}

		if (trees.len() == 0)
		{
			return;
		}

		this.addPerkTree(_actor, ::MSU.Array.rand(trees), _maxTier);
	}

	addPerkTree = function( _actor, _tree, _maxTier = 7 )
	{
		local max = _maxTier > _tree.Tree.len() - 1 ? _tree.Tree.len() - 1 : _maxTier; 

		for (local i = 0; i < max; i++)
		{
			foreach (perk in _tree.Tree[i])
			{
				_actor.getSkills().add(::new(::Const.Perks.PerkDefObjects[perk].Script));
			}
		}
	},

	equipWeapon = function( _actor, _script )
	{
		_actor.getItems().equip(::new("scripts/items/" + _script));

		if (::SSU.DualWield.Paired.find(_script) != null)
		{
			_actor.getItems().equip(::new("scripts/items/" + _script));

			if (::Legends.Weapons.isDualWielding(_actor))
			{
				::Legends.Perks.grant(_actor, ::Legends.Perk.LegendAmbidextrous);
				_actor.getItems().updateDualWield();
			}
		}
	},

	addSellswordsToDraftList = function( _list )
	{
		local regular = 0;

		foreach (background in _list)
		{
			// the pool has been through here already
			if (background == ::Legends.Background.SsuSellsword)
				return;

			if (background == ::Legends.Background.Sellsword || background == "sellsword_background")
				++regular;
		}

		for (local wanted = regular; wanted > 0; --wanted)
		{
			_list.push(::Legends.Background.SsuSellsword);
		}
	},

	addFixed = function( _party, _units )
	{
		if (!("Fixed" in _party))
			_party.Fixed <- [];

		_party.Fixed.extend(_units);
	},

	addTroops = function( _party, _groups )
	{
		foreach (group in _groups)
		{
			local target = null;

			if ("Join" in group)
			{
				target = this.getTroopGroup(_party, group.Join);
				delete group.Join;
			}

			if (target == null)
			{
				_party.Troops.push(group);
				continue;
			}

			// the types of a group are kept in order of cost
			foreach (type in group.Types)
			{
				local index = 0;

				while (index < target.Types.len() && target.Types[index].Cost <= type.Cost)
				{
					++index;
				}

				target.Types.insert(index, type);
			}
		}
	},

	// the group of a party list that has the unit
	getTroopGroup = function( _party, _unit )
	{
		if (_unit == null)
			return null;

		foreach (group in _party.Troops)
		{
			foreach (type in group.Types)
			{
				if (type.Type.Script == _unit.Script)
					return group;
			}
		}

		return null;
	}
}

::SSU.HookHelper.getAllies <- function( _actor )
{
	return ::Tactical.Entities.getAllInstancesAsArray().filter(@(_, _entity) _entity.getID() != _actor.getID() && _entity.isAlive() && !_entity.isDying() && _entity.isPlacedOnMap() && _entity.isAlliedWith(_actor));
}

::SSU.HookHelper.commandAllies <- function( _skill, _user, _effect, _range = 4 )
{
	local myTile = _user.getTile();
	local setCommander = function( _e ) {
		_e.setCommander(_user);
	};

	foreach (ally in ::SSU.HookHelper.getAllies(_user))
	{
		if (myTile.getDistanceTo(ally.getTile()) > _range || ally.getSkills().hasEffect(_effect))
			continue;

		::Legends.Effects.grant(ally, _effect, setCommander);
	}

	::Legends.Effects.grant(_skill, _effect, setCommander);
	return true;
}

::SSU.HookHelper.addSpecialPerks <- function( _player )
{
	local background = _player.getBackground();
	local talents = _player.getTalents();

	if (background == null)
		return;

	foreach (special in ::SSU.SpecialPerks)
	{
		if (special.Attribute < talents.len() && talents[special.Attribute] >= ::SSU.SpecialPerkStars)
			background.addPerk(special.Perk, ::SSU.SpecialPerkRow);
	}
}

::SSU.HookHelper.addBlock <- function( _entity, _tier = 0 )
{
	local flags = _entity.getFlags();

	if (_tier >= 1)
		flags.set("SsuBlockSkilled", true);

	if (_tier >= 2)
		flags.set("SsuBlockMaster", true);

	if (!_entity.getSkills().hasSkill("perk.ssu_block"))
		_entity.getSkills().add(::new("scripts/skills/perks/perk_ssu_block"));
}
