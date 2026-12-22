this.perk_ssu_necro_summon_zombie_dog <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "perk.ssu_necro_summon_zombie_dog";
		this.m.Name = this.Const.Strings.PerkName.SsuNecroSummonZombieDog;
		this.m.Description = this.Const.Strings.PerkDescription.SsuNecroSummonZombieDog;
		this.m.Icon = "ui/perks/ssu_necro_summon_zombie_dog.png";
		this.m.IconDisabled = "ui/perks/ssu_necro_summon_zombie_dog_bw.png";
		this.m.Type = this.Const.SkillType.Perk;
		this.m.Order = this.Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	function onUnlocked()
	{
		local stash = this.World.Assets.getStash();
		stash.add(this.new("scripts/items/spawns/ssu_necro_zombie_dog"));
	}

	function onAdded()
	{
		if (!::Legends.Actives.has(this, ::Legends.Active.SsuNecroSummonZombieDog))
			::Legends.Actives.grant(this, ::Legends.Active.SsuNecroSummonZombieDog);
	}

	function onRemoved()
	{
		::Legends.Actives.remove(this, ::Legends.Active.SsuNecroSummonZombieDog);
	}

});

