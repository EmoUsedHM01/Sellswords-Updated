this.ssu_nomad_holy_leader <- this.inherit("scripts/entity/tactical/humans/nomad_leader", {
	m = {},
	function create()
	{
		this.nomad_leader.create();
		this.m.Type = this.Const.EntityType.SsuNomadHolyLeader;
		this.m.Name = this.Const.Strings.EntityName[this.m.Type];
		this.m.XP = 1000;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/bandit_ranged_agent");
		this.m.AIAgent.setActor(this);
	}

	function onInit()
	{
		this.nomad_leader.onInit();
		local b = this.m.BaseProperties;
		b.ActionPoints += 3;
		b.Hitpoints += 60;
		b.Bravery += 30;
		b.RangedSkill = 110;
		b.RangedDefense += 15;
		b.IsSpecializedInSlings = true;
		b.TargetAttractionMult = 3.0;
		this.m.Hitpoints = b.Hitpoints;
		this.m.IsMiniboss = true;
		this.getSprite("miniboss").setBrush("bust_miniboss");
		this.addSprite("ssu_holy_eyes").setBrush("ssu_nomad_holy_eyes");
		this.m.Skills.add(this.new("scripts/skills/perks/perk_bullseye"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_anticipation"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_legend_perfect_fit"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_legend_ballistics"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_legend_heightened_reflexes"));
		this.m.Skills.update();
	}

	function onFactionChanged()
	{
		this.nomad_leader.onFactionChanged();

		if (this.hasSprite("ssu_holy_eyes"))
			this.getSprite("ssu_holy_eyes").setHorizontalFlipping(!this.isAlliedWithPlayer());
	}

	function assignRandomEquipment()
	{
		this.m.Items.equip(this.new("scripts/items/weapons/legendary/ssu_legendary_sling"));
		this.m.Items.addToBag(this.new("scripts/items/weapons/shamshir"));
		this.m.Items.equip(::Legends.Items.pickArmor([
			[1, "ssu_nomad_holy_leader_armor"]
		]));
		this.m.Items.equip(::Legends.Items.pickHelmet([
			[1, "ssu_nomad_holy_leader_helmet"]
		]));
		this.nomad_leader.assignRandomEquipment();
	}

	function makeMiniboss()
	{
		return false;
	}

});
