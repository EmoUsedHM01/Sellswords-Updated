this.perk_ssu_necro_summon_skeleton <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "perk.ssu_necro_summon_skeleton";
		this.m.Name = this.Const.Strings.PerkName.SsuNecroSummonSkeleton;
		this.m.Description = this.Const.Strings.PerkDescription.SsuNecroSummonSkeleton;
		this.m.Icon = "ui/perks/ssu_necro_summon_skeleton.png";
		this.m.IconDisabled = "ui/perks/ssu_necro_summon_skeleton_bw.png";
		this.m.Type = this.Const.SkillType.Perk;
		this.m.Order = this.Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	function onUnlocked()
	{
		local stash = this.World.Assets.getStash();
		stash.add(this.new("scripts/items/spawns/legend_skeleton_item"));
	}

	function onAdded()
	{
		if (!::Legends.Actives.has(this, ::Legends.Active.SsuNecroSummonSkeleton))
			::Legends.Actives.grant(this, ::Legends.Active.SsuNecroSummonSkeleton);
	}

	function onRemoved()
	{
		::Legends.Actives.remove(this, ::Legends.Active.SsuNecroSummonSkeleton);
	}

});

