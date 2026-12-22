this.perk_ssu_necro_zombie_fallen_hero <- this.inherit("scripts/skills/skill", {
	m = {
		IsRightActor = false
	},
	function create()
	{
		this.m.ID = "perk.ssu_necro_zombie_fallen_hero";
		this.m.Name = this.Const.Strings.PerkName.SsuNecroZombieFallenHero;
		this.m.Description = this.Const.Strings.PerkDescription.SsuNecroZombieFallenHero;
		this.m.Icon = "ui/perks/ssu_necro_zombie_fallen_hero.png";
		this.m.Type = this.Const.SkillType.Perk;
		this.m.Order = this.Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	function onAdded()
	{
		local actor = this.getContainer().getActor().get();

		if (this.isKindOf(actor, "ssu_necro_undead_player"))
		{
			this.m.IsRightActor = true;
			actor.m.IsResurrectingOnFatality = true;
		}

		if (!::Legends.Traits.has(this, ::Legends.Trait.RacialSsuNecroFallenHero))
			::Legends.Traits.grant(this, ::Legends.Trait.RacialSsuNecroFallenHero);
	}

	function onRemoved()
	{
		if (this.m.IsRightActor)
			this.getContainer().getActor().m.IsResurrectingOnFatality = false;

		::Legends.Traits.remove(this, ::Legends.Trait.RacialSsuNecroFallenHero);
	}

});