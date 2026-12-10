::Const.CharacterProperties.IsSpecializedInFirearms <- false;

::Mod_Sellswords.Firearms <- {
	MatchlockIDs = [
		"weapon.ssu_matchlock",
		"weapon.ssu_named_matchlock"
	],
	FlintlockID = "weapon.ssu_flintlocks",
	PistolID = "weapon.ssu_flintlock",
	TakeAimID = "effects.ssu_take_aim",

	function isMatchlock( _item )
	{
		return _item != null && this.MatchlockIDs.find(_item.getID()) != null;
	}

	function isFlintlocks( _item )
	{
		return _item != null && _item.getID() == this.FlintlockID;
	}

	function isPistol( _item )
	{
		return _item != null && _item.getID() == this.PistolID;
	}

	function isLoadedByShot( _item )
	{
		return this.isFlintlocks(_item) || this.isPistol(_item);
	}

	function getPistols( _actor )
	{
		local ret = [];

		foreach (slot in [::Const.ItemSlot.Mainhand, ::Const.ItemSlot.Offhand])
		{
			local item = _actor.getItems().getItemAtSlot(slot);

			if (this.isPistol(item))
				ret.push(item);
		}

		return ret;
	}

	function getReloadTarget( _actor, _item )
	{
		local guns = this.isPistol(_item) ? this.getPistols(_actor) : [_item];

		foreach (gun in guns)
		{
			if (!gun.isFullyLoaded())
				return gun;
		}

		return null;
	}

	function hasFirearm( _actor )
	{
		return this.isFirearm(_actor.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand)) || this.isFirearm(_actor.getItems().getItemAtSlot(::Const.ItemSlot.Offhand));
	}

	function applyOffhandDamage( _properties, _actor, _gun )
	{
		if (_gun == null || _gun.getCurrentSlotType() != ::Const.ItemSlot.Offhand)
			return;

		local main = _actor.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand);

		if (main != null && main.isItemType(::Const.Items.ItemType.Weapon))
		{
			_properties.DamageRegularMin -= main.m.RegularDamage;
			_properties.DamageRegularMax -= main.m.RegularDamageMax;
			_properties.DamageDirectAdd -= main.m.DirectDamageAdd;

			if (main.m.ArmorDamageMult != 0)
				_properties.DamageArmorMult /= main.m.ArmorDamageMult;
		}

		_properties.DamageRegularMin += _gun.m.RegularDamage;
		_properties.DamageRegularMax += _gun.m.RegularDamageMax;
		_properties.DamageDirectAdd += _gun.m.DirectDamageAdd;
		_properties.DamageArmorMult *= _gun.m.ArmorDamageMult;
	}

	function isFirearm( _item )
	{
		return _item != null && _item.isItemType(::Const.Items.ItemType.RangedWeapon) && _item.isWeaponType(::Const.Items.WeaponType.Firearm);
	}

	function isSkill( _skill )
	{
		switch (_skill.getID())
		{
		case "actives.fire_handgonne":
		case "actives.ssu_fire_shot":
		case "actives.ssu_fire_shell":
		case "actives.ssu_rapid_shots":
			return true;
		}

		return _skill.getID() == ::Legends.Actives.getID(::Legends.Active.LegendLineThemUp);
	}

	function isSpecialized( _properties )
	{
		return _properties.IsSpecializedInFirearms;
	}

	// the equipped powder or shot bag, null when there is none
	function getAmmoItem( _actor )
	{
		local item = _actor.getItems().getItemAtSlot(::Const.ItemSlot.Ammo);

		if (item == null || item.getAmmoType() != ::Const.Items.AmmoType.Powder)
			return null;

		return item;
	}

	function getAmmo( _actor )
	{
		local item = this.getAmmoItem(_actor);
		return item == null ? 0 : item.getAmmo();
	}

	// shot ammo turns a firearm into a precision weapon
	function usesShot( _actor )
	{
		local item = this.getAmmoItem(_actor);
		return item != null && item.isSsuShot();
	}

	// powder bags turn a firearm into a scatter weapon
	function usesPowder( _actor )
	{
		local item = this.getAmmoItem(_actor);
		return item != null && !item.isSsuShot();
	}

	// Dense Fragmentation Bags make every firearm skill hit twice
	function getHits( _actor )
	{
		local item = this.getAmmoItem(_actor);
		return item != null && ::isKindOf(item, "large_powder_bag") ? 2 : 1;
	}

	// how many times the usual durability a shot costs the weapon
	function getWear( _actor )
	{
		local item = this.getAmmoItem(_actor);
		return item != null && (::isKindOf(item, "large_powder_bag") || ::isKindOf(item, "ssu_tungsten_shot")) ? 3 : 1;
	}

	function hasTakeAim( _actor )
	{
		return _actor.getSkills().hasSkill(this.TakeAimID);
	}

	function consumeTakeAim( _actor )
	{
		if (!this.hasTakeAim(_actor))
			return false;

		_actor.getSkills().removeByID(this.TakeAimID);
		return true;
	}

	function shellshock( _target )
	{
		if (::Legends.S.isEntityNullOrDead(_target))
			return;

		::Legends.Effects.grant(_target, ::Legends.Effect.Shellshocked);
	}

	function grantEnemyPerks( _actor )
	{
		if (!this.isFirearm(_actor.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand)))
			return;

		foreach (perk in ["ssu_take_aim", "ssu_mastery_firearm"])
		{
			if (!_actor.getSkills().hasSkill("perk." + perk))
				_actor.getSkills().add(::new("scripts/skills/perks/perk_" + perk));
		}
	}

	function addMatchlockSkills( _item )
	{
		_item.addSkill(::new("scripts/skills/actives/ssu_fire_shot"));
		::Legends.Actives.grant(_item, ::Legends.Active.LegendLineThemUp);
		::Legends.Actives.grant(_item, ::Legends.Active.LegendImprovisedStrike);
		::Legends.Actives.grant(_item, ::Legends.Active.ReloadHandgonne);
	}

	function getAmmoTooltip( _id, _actor )
	{
		local ammo = this.getAmmo(_actor);

		if (ammo > 0)
		{
			return {
				id = _id,
				type = "text",
				icon = "ui/icons/ammo.png",
				text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.ssu_firearms.AmmoLeft, ammo)
			};
		}

		return {
			id = _id,
			type = "text",
			icon = "ui/tooltips/warning.png",
			text = ::Mod_Sellswords.Strings.ssu_firearms.AmmoNeeded
		};
	}

	function getReloadTooltip( _id )
	{
		return {
			id = _id,
			type = "text",
			icon = "ui/tooltips/warning.png",
			text = ::Mod_Sellswords.Strings.ssu_firearms.MustReload
		};
	}

	function getTakeAimTooltip( _id, _text )
	{
		return {
			id = _id,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Mod_Sellswords.text(::Mod_Sellswords.Strings.ssu_firearms.TakeAim, _text)
		};
	}

	function getBarrageTooltip( _id )
	{
		return {
			id = _id,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Mod_Sellswords.Strings.ssu_firearms.Barrage
		};
	}
};

local isCharacterWeaponSpecialized = ::Legends.Weapons.isCharacterWeaponSpecialized;
::Legends.Weapons.isCharacterWeaponSpecialized = function ( _properties, _weapon )
{
	if (!_weapon.isWeaponType(::Const.Items.WeaponType.Firearm))
		return isCharacterWeaponSpecialized(_properties, _weapon);

	if (_properties.IsSpecializedInFirearms)
		return true;

	if (!_properties.IsSpecializedInCrossbows || _weapon.isWeaponType(::Const.Items.WeaponType.Crossbow))
		return isCharacterWeaponSpecialized(_properties, _weapon);

	_properties.IsSpecializedInCrossbows = false;
	local ret = isCharacterWeaponSpecialized(_properties, _weapon);
	_properties.IsSpecializedInCrossbows = true;
	return ret;
}

local getWeaponPerkTree = ::Const.GetWeaponPerkTree;
::Const.GetWeaponPerkTree = function ( _item )
{
	local ret = getWeaponPerkTree(_item);

	if (ret == null || !_item.isWeaponType(::Const.Items.WeaponType.Firearm) || _item.isWeaponType(::Const.Items.WeaponType.Crossbow))
		return ret;

	foreach (i, tree in ret)
	{
		if (tree == ::Const.Perks.CrossbowTree)
			ret[i] = ::Const.Perks.FirearmTree;
	}

	return ret;
}
