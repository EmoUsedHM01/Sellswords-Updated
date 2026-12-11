this.ssu_brigand <- this.inherit("scripts/entity/tactical/human", {
	m = {
		IsVeteran = false
	},
	function getActorValues()
	{
		return this.m.IsVeteran ? this.Const.Tactical.Actor.SsuBrigandVeteran : this.Const.Tactical.Actor.SsuBrigand;
	}

	function getEntityType()
	{
		return this.m.IsVeteran ? this.Const.EntityType.SsuBrigandVeteran : this.Const.EntityType.SsuBrigand;
	}

	function create()
	{
		this.m.Type = this.getEntityType();
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.getActorValues().XP;
		this.human.create();
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.UntidyMale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = this.Const.Beards.Raider;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/ssu_brigand_agent");
		this.m.AIAgent.setActor(this);
	}

	function onInit()
	{
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.getActorValues());

		if (("Assets" in this.World) && this.World.Assets != null && this.World.Assets.getEconomicDifficulty() == this.Const.Difficulty.Legendary)
		{
			local dc = this.World.getTime().Days;
			local dca = this.Math.floor(dc/50) + this.Math.floor(dc/100) + this.Math.floor(dc/150) + this.Math.floor(dc/200);
			dca = this.Math.min(dca, 8 + this.Math.floor(dc/100));
			b.MeleeSkill += dca;
			b.MeleeDefense += 0.5 * dca;
			b.RangedSkill += dca;
			b.RangedDefense += 0.5 * dca;
			b.Bravery += dca;
			b.Hitpoints += 2 * dca;
		}

		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_bandits");
		local dirt = this.getSprite("dirt");
		dirt.Visible = true;
		dirt.Alpha = this.Math.rand(150, 255);
		this.getSprite("armor").Saturation = 0.85;
		this.getSprite("helmet").Saturation = 0.85;
		this.getSprite("helmet_damage").Saturation = 0.85;

		::Legends.Perks.grant(this, ::Legends.Perk.SpecSword);
		this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_mastery_firearm"));
		::Legends.Perks.grant(this, ::Legends.Perk.Dodge);
		::Legends.Perks.grant(this, ::Legends.Perk.Pathfinder);
		::Legends.Perks.grant(this, ::Legends.Perk.QuickHands);

		if (this.m.IsVeteran)
		{
			::Legends.Perks.grant(this, ::Legends.Perk.Anticipation);
			::Legends.Perks.grant(this, ::Legends.Perk.Backstabber);
			::Legends.Perks.grant(this, ::Legends.Perk.Relentless);
			::Legends.Perks.grant(this, ::Legends.Perk.Overwhelm);
		}

		if (::Legends.isLegendaryDifficulty())
		{
			::Legends.Perks.grant(this, ::Legends.Perk.LegendBallistics);
			::Legends.Traits.grant(this, ::Legends.Trait.Fearless);
		}
	}

	function assignRandomEquipment()
	{
		local blades = [
			"weapons/falchion",
			"weapons/scimitar"
		];
		this.m.Items.equip(this.new("scripts/items/" + blades[this.Math.rand(0, blades.len() - 1)]));
		this.m.Items.equip(this.new("scripts/items/weapons/ssu_flintlock"));
		this.m.Items.equip(this.new("scripts/items/ammo/ssu_lead_shot"));

		this.m.Items.equip(::Legends.Items.pickArmor([
			[1, this.m.IsVeteran ? "ssu_brigand_veteran_armor" : "ssu_brigand_armor"]
		]));
		local helmet = ::Legends.Items.pickHelmet([
			[1, this.m.IsVeteran ? "ssu_brigand_veteran_helmet" : "ssu_brigand_helmet"]
		]);

		if (helmet != null)
			this.m.Items.equip(helmet);

		local weight = 0;

		foreach (slot in [this.Const.ItemSlot.Body, this.Const.ItemSlot.Head])
		{
			local item = this.m.Items.getItemAtSlot(slot);

			if (item != null)
				weight -= item.getStaminaModifier();
		}

		if (weight >= 20)
			::Legends.Perks.grant(this, ::Legends.Perk.LegendLithe);
		else
			::Legends.Perks.grant(this, ::Legends.Perk.Nimble);
	}

});
