this.perk_ssu_grandslam <- this.inherit("scripts/skills/skill", {
	m = {
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuGrandslam);
	}
	
	function onAfterUpdate( _properties )
	{
		local bodyHealth = this.getContainer().getActor().getHitpoints();
		bodyHealth = this.Math.min(150, bodyHealth);
		_properties.MeleeDefense -= (0.08 * bodyHealth);
		_properties.RangedDefense -= (0.08 * bodyHealth);
		_properties.Initiative -= (0.08 * bodyHealth);
		
		local skills = this.getContainer().getAllSkillsOfType(this.Const.SkillType.Active);
		foreach (s in skills)
		{
			local weapon = s.getItem();
			local throwing = weapon != null && weapon.isItemType(this.Const.Items.ItemType.Weapon) && weapon.isWeaponType(this.Const.Items.WeaponType.Throwing);
			local polearm = weapon != null && weapon.isItemType(this.Const.Items.ItemType.MeleeWeapon);

			if (s.isAttack() && (!s.isRanged() || throwing || polearm))
			{
				s.m.ActionPointCost += 1;
				s.m.FatigueCost += this.Math.ceil(0.04 * bodyHealth);
			}		
		}
	}
	
});
