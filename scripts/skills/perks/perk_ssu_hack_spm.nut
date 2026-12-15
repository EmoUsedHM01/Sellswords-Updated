this.perk_ssu_hack_spm <- this.inherit("scripts/skills/skill", {
	m = {
		CullTargetMorale = -1
	},
	function create()
	{
		this.m.ID = "perk.ssu_hack_spm";
		this.m.Name = this.Const.Strings.PerkName.SsuHackSpm;
		this.m.Description = this.Const.Strings.PerkDescription.SsuHackSpm;
		this.m.Icon = "ui/perks/ssu_hack_spm.png";
		this.m.Type = this.Const.SkillType.Perk;
		this.m.Order = this.Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	function isCull( _skill )
	{
		return _skill != null && _skill.getID() == ::Legends.Actives.getID(::Legends.Active.LegendCull);
	}

	// the morale of the target is noted when the attack is rolled, a dying target may no longer tell
	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_targetEntity != null && this.isCull(_skill))
			this.m.CullTargetMorale = _targetEntity.getMoraleState();
	}

	// Cull gives back half its cost for killing a wavering or breaking enemy and all of it for a fleeing one
	function onTargetKilled( _targetEntity, _skill )
	{
		if (!this.isCull(_skill))
			return;

		local refund = 0.0;

		if (this.m.CullTargetMorale == this.Const.MoraleState.Fleeing)
			refund = 1.0;
		else if (this.m.CullTargetMorale == this.Const.MoraleState.Wavering || this.m.CullTargetMorale == this.Const.MoraleState.Breaking)
			refund = 0.5;

		this.m.CullTargetMorale = -1;

		if (refund == 0.0)
			return;

		local actor = this.getContainer().getActor();
		local ap = this.Math.floor(_skill.getActionPointCost() * refund);
		local fatigue = this.Math.floor(_skill.getFatigueCost() * refund);
		actor.setActionPoints(this.Math.min(actor.getActionPointsMax(), actor.getActionPoints() + ap));
		actor.setFatigue(this.Math.max(0, actor.getFatigue() - fatigue));

		if (!actor.isHiddenToPlayer())
			this.Tactical.EventLog.log(::Mod_Sellswords.text(::Mod_Sellswords.Strings.perk_ssu_hack_spm.Log, this.Const.UI.getColorizedEntityName(actor), ap, fatigue));
	}

});
