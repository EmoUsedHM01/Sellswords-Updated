this.ssu_necro_dog_body_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		::Legends.Blueprints.onCreate(this, ::SSU.Blueprint.SsuNecroDogBody);
		this.blueprint.create();
	}

});
