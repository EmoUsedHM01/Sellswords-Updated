this.ssu_tungsten_shot_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		::Legends.Blueprints.onCreate(this, ::Mod_Sellswords.Blueprint.SsuTungstenShot);
		this.blueprint.create();
	}

});
