this.ssu_afarit_ifrit_agent <- this.inherit("scripts/ai/tactical/agents/golem_agent", {
	m = {},
	function create()
	{
		this.golem_agent.create();
	}

	function onAddBehaviors()
	{
		this.addBehavior(this.new("scripts/ai/tactical/behaviors/ai_engage_melee"));
		this.addBehavior(this.new("scripts/ai/tactical/behaviors/ssu_afarit_ai_move_to_merge"));
		this.addBehavior(this.new("scripts/ai/tactical/behaviors/ssu_afarit_ai_merge"));
		this.addBehavior(this.new("scripts/ai/tactical/behaviors/ai_attack_default"));
		this.addBehavior(this.new("scripts/ai/tactical/behaviors/ai_attack_bow"));
	}

});
