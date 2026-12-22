this.ssu_legendary_flail_effect <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "effects.ssu_legendary_flail";
		this.m.Name = " ";
		this.m.Description = " ";
		this.m.Icon = "";
		this.m.Type = this.Const.SkillType.Special | this.Const.SkillType.StatusEffect;
		this.m.Order = this.Const.SkillOrder.VeryLast;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = true;
	}

	function getTooltip()
	{
		return this.getDefaultTooltip();
	}

	function heal( _amount, _log )
	{
		local actor = this.getContainer().getActor();
		local healed = this.Math.min(actor.getHitpointsMax() - actor.getHitpoints(), _amount);

		if (healed <= 0)
			return;

		actor.setHitpoints(actor.getHitpoints() + healed);
		actor.setDirty(true);

		if (!actor.isHiddenToPlayer())
			this.Tactical.EventLog.log(::SSU.text(_log, this.Const.UI.getColorizedEntityName(actor), healed));
	}

	function onMiasma()
	{
		this.heal(this.Math.rand(5, 10), ::SSU.Strings.ssu_legendary_flail_effect.Log);
	}

	function onBeforeDamageReceived( _attacker, _skill, _hitInfo, _properties )
	{
		if (_skill == null || _skill.getID().find("poison") == null)
			return;

		local damage = this.Math.round(_hitInfo.DamageRegular);
		_hitInfo.DamageMinimum = 0;
		_properties.DamageReceivedTotalMult = 0.0;
		this.heal(damage, ::SSU.Strings.ssu_legendary_flail_effect.LogPoison);
	}

});
