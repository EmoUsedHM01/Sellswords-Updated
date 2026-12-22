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

	function onMiasma()
	{
		local actor = this.getContainer().getActor();
		local healed = this.Math.min(actor.getHitpointsMax() - actor.getHitpoints(), this.Math.rand(5, 10));

		if (healed <= 0)
			return;

		actor.setHitpoints(actor.getHitpoints() + healed);
		actor.setDirty(true);

		if (!actor.isHiddenToPlayer())
			this.Tactical.EventLog.log(::SSU.text(::SSU.Strings.ssu_legendary_flail_effect.Log, this.Const.UI.getColorizedEntityName(actor), healed));
	}

});
