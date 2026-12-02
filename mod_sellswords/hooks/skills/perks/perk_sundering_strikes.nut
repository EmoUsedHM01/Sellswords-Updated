::Mod_Sellswords.HooksMod.hook("scripts/skills/perks/perk_sundering_strikes", function ( q ) {

	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		local weapon = this.getContainer().getActor().getMainhandItem();

		if (weapon != null && weapon.isItemType(this.Const.Items.ItemType.TwoHanded))
			_properties.DamageArmorMult += 0.1;
	}

});