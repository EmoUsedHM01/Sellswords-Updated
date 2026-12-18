this.ssu_enraged_hyena_sequence_item <- this.inherit("scripts/items/misc/anatomist/ssu_sequence_item", {
	m = {},
	function create()
	{
		this.ssu_sequence_item.create();
		this.m.ID = "misc.ssu_enraged_hyena_sequence";
		this.m.Name = ::Mod_Sellswords.Strings.ssu_enraged_hyena_sequence_item.Name;
		this.m.Description = ::Mod_Sellswords.Strings.ssu_enraged_hyena_sequence_item.Description;
		this.m.Icon = "consumables/legend_potion_raging_hyena.png";
		this.m.IconLarge = "";
		this.m.Value = 10000;
		this.m.Sequence = "hyena";
		this.m.IsStrong = true;
	}

});
