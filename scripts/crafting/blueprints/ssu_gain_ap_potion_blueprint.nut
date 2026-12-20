this.ssu_gain_ap_potion_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		::Legends.Blueprints.onCreate(this, ::SSU.Blueprint.SsuGainApPotion);
		this.blueprint.create();
	}

});
