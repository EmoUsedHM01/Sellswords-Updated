this.perk_ssu_irresistibleimpulse <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuIrresistibleimpulse);
		this.m.Icon = "ui/perks/legend_smackdown.png";
		this.m.IsHidden = true;
	}

});


