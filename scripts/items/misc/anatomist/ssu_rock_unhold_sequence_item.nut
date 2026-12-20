this.ssu_rock_unhold_sequence_item <- this.inherit("scripts/items/misc/anatomist/ssu_sequence_item", {
	m = {},
	function create()
	{
		this.ssu_sequence_item.create();
		this.m.ID = "misc.ssu_rock_unhold_sequence";
		this.m.Name = ::SSU.Strings.ssu_rock_unhold_sequence_item.Name;
		this.m.Description = ::SSU.Strings.ssu_rock_unhold_sequence_item.Description;
		this.m.Icon = "consumables/legend_potion_rock_unhold.png";
		this.m.IconLarge = "";
		this.m.Value = 20000;
		this.m.Sequence = "unhold";
		this.m.IsStrong = true;
	}

});
