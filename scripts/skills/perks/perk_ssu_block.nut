this.perk_ssu_block <- this.inherit("scripts/skills/skill", {
	m = {
		Tiers = [
			{ Success = 60, Partial = 20 },
			{ Success = 65, Partial = 30 },
			{ Success = 70, Partial = 40 }
		]
	},
	function create()
	{
		this.m.ID = "perk.ssu_block";
		this.m.Name = this.Const.Strings.PerkName.SsuBlock;
		this.m.Description = ::SSU.Strings.perk_ssu_block.Description;
		this.m.Icon = "ui/perks/ssu_block.png";
		this.m.Type = this.Const.SkillType.Perk | this.Const.SkillType.StatusEffect;
		this.m.Order = this.Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	// 0 = Block Training, 1 = Skilled Blocker, 2 = Master Blocker
	function getTier()
	{
		local flags = this.getContainer().getActor().getFlags();

		if (flags.has("SsuBlockMaster"))
			return 2;

		if (flags.has("SsuBlockSkilled"))
			return 1;

		return 0;
	}

	function getName()
	{
		if (this.getContainer() == null || this.getContainer().getActor() == null)
			return this.m.Name;

		return ::SSU.Strings.perk_ssu_block.Names[this.getTier()];
	}

	function getTooltip()
	{
		local tooltip = this.skill.getTooltip();
		local tier = this.m.Tiers[this.getTier()];
		tooltip.push({
			id = 10,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::SSU.text(::SSU.Strings.perk_ssu_block.Tooltip, 100 - tier.Success, tier.Partial)
		});
		return tooltip;
	}

	function onBeforeDamageReceived( _attacker, _skill, _hitInfo, _properties )
	{
		if (_attacker == null || _attacker.getID() == this.getContainer().getActor().getID() || _skill == null || !_skill.isAttack() || _skill.isRanged() || !_skill.isUsingHitchance())
			return;

		local tier = this.m.Tiers[this.getTier()];
		local roll = this.Math.rand(1, 100);
		local ourMeleeSkill = this.getContainer().getActor().getCurrentProperties().getMeleeSkill();
		local enemyMeleeSkill = this.Math.max(1, _attacker.getCurrentProperties().getMeleeSkill());
		local bonus;

		if (roll * ourMeleeSkill >= 100 * enemyMeleeSkill)
			bonus = tier.Success;
		else
			bonus = this.Math.max(0, this.Math.floor(tier.Partial * 0.01 * roll * ourMeleeSkill / enemyMeleeSkill));

		_properties.DamageReceivedTotalMult *= (1 - 0.01 * bonus);

		if (bonus >= 10)
			this.Tactical.EventLog.log(::SSU.text(::SSU.Strings.perk_ssu_block.Log, this.Const.UI.getColorizedEntityName(this.getContainer().getActor()), bonus));
	}

});
