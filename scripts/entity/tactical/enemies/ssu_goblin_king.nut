this.ssu_goblin_king <- this.inherit("scripts/entity/tactical/enemies/goblin_leader", {
	m = {},
	function create()
	{
		this.goblin_leader.create();
		this.m.Type = this.Const.EntityType.SsuGoblinKing;
		this.m.Name = this.Const.Strings.EntityName[this.m.Type];
		this.m.XP = 1200;
		this.m.IsGeneratingKillName = false;
	}

	function onInit()
	{
		this.goblin_leader.onInit();
		local b = this.m.BaseProperties;
		b.Hitpoints = 420;
		b.Bravery = 210;
		b.MeleeSkill = 85;
		b.RangedSkill = 95;
		b.MeleeDefense = 25;
		b.RangedDefense = 30;
		b.IsImmuneToStun = true;
		b.Armor = [250, 200];
		b.ArmorMax = [250, 200];
		this.m.Hitpoints = b.Hitpoints;
		this.m.IsMiniboss = true;
		this.m.Skills.removeByID("perk.pathfinder");
		this.m.ActionPointCosts = [];

		foreach (cost in this.Const.DefaultMovementAPCost)
		{
			this.m.ActionPointCosts.push(cost == 0 ? 0 : cost + 2);
		}

		this.m.Items.getAppearance().Body = "ssu_bust_king_gob_body";
		local body = this.getSprite("body");
		body.setBrush("ssu_bust_king_gob_body");
		body.Color = this.createColor("#ffffff");
		body.Saturation = 1.0;
		local head = this.getSprite("head");
		head.setBrush("ssu_bust_king_gob_head");
		head.Color = body.Color;
		head.Saturation = body.Saturation;
		this.getSprite("armor").setBrush("ssu_bust_king_gob_armor");
		this.getSprite("helmet").setBrush("ssu_bust_king_gob_helm");
		this.getSprite("miniboss").setBrush("bust_miniboss");
		::Legends.Perks.grant(this, ::Legends.Perk.LegendBallistics);
		::Legends.Perks.grant(this, ::Legends.Perk.Executioner);
		::Legends.Perks.grant(this, ::Legends.Perk.CripplingStrikes);
		this.m.Skills.update();
	}

	function assignRandomEquipment()
	{
		this.m.Items.equip(this.new("scripts/items/weapons/legendary/ssu_legendary_crossbow"));
		this.m.Items.addToBag(this.new("scripts/items/weapons/greenskins/goblin_spiked_balls"));
		this.m.Items.addToBag(this.new("scripts/items/weapons/greenskins/goblin_spiked_balls"));
	}

	function onAppearanceChanged( _appearance, _setDirty = true )
	{
		this.goblin_leader.onAppearanceChanged(_appearance, false);
		local armor = this.getSprite("armor");
		armor.setBrush("ssu_bust_king_gob_armor");
		armor.Visible = true;
		local helmet = this.getSprite("helmet");
		helmet.setBrush("ssu_bust_king_gob_helm");
		helmet.Visible = true;
		this.setDirty(_setDirty);
	}

	function onUpdateInjuryLayer()
	{
		this.getSprite("injury").Visible = false;
		this.getSprite("injury_body").Visible = false;
	}

	function onDeath( _killer, _skill, _tile, _fatalityType )
	{
		local flip = this.Math.rand(1, 100) < 50;

		if (_tile != null)
		{
			this.m.IsCorpseFlipped = flip;
			local decal = _tile.spawnDetail("ssu_bust_king_gob_body_dead", this.Const.Tactical.DetailFlag.Corpse, flip);
			decal.setBrightness(0.9);
			decal.Scale = 0.95;

			if (_fatalityType != this.Const.FatalityType.Decapitated)
			{
				decal = _tile.spawnDetail("ssu_bust_king_gob_head_dead", this.Const.Tactical.DetailFlag.Corpse, flip);
				decal.setBrightness(0.9);
				decal.Scale = 0.95;
			}
			else
			{
				local decap = this.Tactical.spawnHeadEffect(this.getTile(), [
					"ssu_bust_king_gob_head_dead"
				], this.createVec(-50, 30), 180.0, "ssu_bust_king_gob_head_dead_bloodpool");
				decap[0].setBrightness(0.9);
				decap[0].Scale = 0.95;
			}

			if (_skill && _skill.getProjectileType() == this.Const.ProjectileType.Arrow)
			{
				decal = _tile.spawnDetail("ssu_bust_king_gob_body_dead_arrows", this.Const.Tactical.DetailFlag.Corpse, flip);
				decal.Scale = 0.95;
			}
			else if (_skill && _skill.getProjectileType() == this.Const.ProjectileType.Javelin)
			{
				decal = _tile.spawnDetail("ssu_bust_king_gob_body_dead_javelin", this.Const.Tactical.DetailFlag.Corpse, flip);
				decal.Scale = 0.95;
			}

			this.spawnTerrainDropdownEffect(_tile);
		}

		local deathLoot = this.getItems().getDroppableLoot(_killer);
		local tileLoot = this.getLootForTile(_killer, deathLoot);
		this.dropLoot(_tile, tileLoot, !flip);
		local corpse = this.generateCorpse(_tile, _fatalityType, _killer);

		if (_tile == null)
		{
			this.Tactical.Entities.addUnplacedCorpse(corpse);
		}
		else
		{
			_tile.Properties.set("Corpse", corpse);
			this.Tactical.Entities.addCorpse(_tile);
		}

		this.actor.onDeath(_killer, _skill, _tile, _fatalityType);
		::SSU.doPotionDrop(_killer, _skill, _tile, _fatalityType, 5, "scripts/items/misc/anatomist/ssu_goblin_sequence_item");
	}

	function makeMiniboss()
	{
		return false;
	}

});
