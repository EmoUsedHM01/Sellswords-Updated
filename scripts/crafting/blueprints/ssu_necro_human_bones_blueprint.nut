this.ssu_necro_human_bones_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		::Legends.Blueprints.onCreate(this, ::SSU.Blueprint.SsuNecroHumanBones);
		this.blueprint.create();
	}

});
