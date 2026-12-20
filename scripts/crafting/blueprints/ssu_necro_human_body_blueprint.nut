this.ssu_necro_human_body_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		::Legends.Blueprints.onCreate(this, ::SSU.Blueprint.SsuNecroHumanBody);
		this.blueprint.create();
	}

});
