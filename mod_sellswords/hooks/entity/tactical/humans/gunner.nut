::Mod_Sellswords.HooksMod.hook("scripts/entity/tactical/humans/gunner", function( q ) {

	q.onInit = @( __original ) function()
	{
		__original();
		this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_take_aim"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_ssu_mastery_firearm"));

		if (("Assets" in this.World) && this.World.Assets != null && this.World.Assets.getEconomicDifficulty() == this.Const.Difficulty.Legendary)
		{
			local dc = this.World.getTime().Days;
			local dca = this.Math.floor(dc/50) + this.Math.floor(dc/100) + this.Math.floor(dc/150) + this.Math.floor(dc/200);
			dca = this.Math.min(dca, 8 + this.Math.floor(dc/100));
			this.m.BaseProperties.MeleeSkill += dca;
			this.m.BaseProperties.MeleeDefense += 0.5 * dca;
			this.m.BaseProperties.RangedSkill += dca;
			this.m.BaseProperties.RangedDefense += 0.5 * dca;
			this.m.BaseProperties.Bravery += dca;
			this.m.BaseProperties.Hitpoints += 2 * dca;
		}
	}

	q.assignRandomEquipment = @( __original ) function()
	{
		__original();
		
		local r;
		local banner = 3;
		local dc = this.World.getTime().Days;
		local mn = this.World.Statistics.getFlags().getAsInt("ArenaRegularFightsWon");	
		dc = this.Math.max(dc, mn * 3);			
		r = this.Math.rand(1, 2);

		if (r == 1)
		{
			this.m.Items.addToBag(this.new("scripts/items/weapons/oriental/light_southern_mace"));
		}
		else if (r == 2)
		{
			this.m.Items.addToBag(this.new("scripts/items/weapons/oriental/saif"));
		}

		this.m.Items.equip(this.new("scripts/items/weapons/oriental/handgonne"));
		this.m.Items.equip(this.new("scripts/items/ammo/powder_bag"));

		if (this.Math.rand(1, 2) == 1)
		{
			local item = this.m.Items.getItemAtSlot(this.Const.ItemSlot.Mainhand);

			if (item != null)
				this.m.Items.unequip(item);

			this.m.Items.equip(this.new("scripts/items/weapons/ssu_matchlock"));
		}

		if (this.Math.rand(1, 2) == 1)
		{
			local item = this.m.Items.getItemAtSlot(this.Const.ItemSlot.Ammo);

			if (item != null)
				this.m.Items.unequip(item);

			this.m.Items.equip(this.new("scripts/items/ammo/ssu_lead_shot"));
		}
		
		if (dc <= 60)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "oriental/padded_vest"],		  
				[0, "ssu_gunner_mid_light_armor"],	   //90 
				[0, "ssu_gunner_late_armor"],	   //115 					
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([				
				[1, "oriental/gunner_hat"],		  
				[0, "ssu_gunner_helmet"],							
			]));
		}
		else if (dc <= 90)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "oriental/padded_vest"],		  
				[1, "ssu_gunner_mid_light_armor"],	   //90 
				[0, "ssu_gunner_late_armor"],	   //115 					
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([				
				[1, "oriental/gunner_hat"],		  
				[0, "ssu_gunner_helmet"],							
			]));
		}			
		else if (dc <= 120)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([
				[1, "oriental/padded_vest"],		  
				[2, "ssu_gunner_mid_light_armor"],	   //90 
				[1, "ssu_gunner_late_armor"],	   //115 					
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([				
				[1, "oriental/gunner_hat"],		  
				[1, "ssu_gunner_helmet"],							
			]));
		}	
		else if (dc <= 150)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([		 
				[1, "ssu_gunner_mid_light_armor"],	   //90 
				[1, "ssu_gunner_late_armor"],	   //115 					
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([				
				[1, "oriental/gunner_hat"],		  
				[2, "ssu_gunner_helmet"],							
			]));
		}
		else if (dc > 150)
		{
			this.m.Items.equip(::Legends.Items.pickArmor([		 
				[1, "ssu_gunner_mid_light_armor"],	   //90 
				[3, "ssu_gunner_late_armor"],	   //115 					
			]));
			this.m.Items.equip(::Legends.Items.pickHelmet([					   
				[1, "ssu_gunner_helmet"],							
			]));
		}				
	}

	q.makeMiniboss <- function()
	{
		if (!this.actor.makeMiniboss())
			return false;

		this.getSprite("miniboss").setBrush("bust_miniboss");
		this.m.Items.equip(this.new("scripts/items/weapons/named/named_handgonne"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_anticipation"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_fearsome"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_legend_ballistics"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_legend_hair_splitter"));

		return true;
	}

});	