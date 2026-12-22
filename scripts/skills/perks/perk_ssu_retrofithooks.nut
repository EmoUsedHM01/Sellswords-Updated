this.perk_ssu_retrofithooks <- this.inherit("scripts/skills/skill", {
	m = {
		TilesUsed = []
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuRetrofithooks);
		this.m.Icon = "ui/perks/legend_smackdown.png";
		this.m.SoundOnUse = [
			"sounds/combat/hook_01.wav",
			"sounds/combat/hook_02.wav",
			"sounds/combat/hook_03.wav"
		];
		this.m.SoundOnHitHitpoints = [
			"sounds/combat/hook_hit_01.wav",
			"sounds/combat/hook_hit_02.wav",
			"sounds/combat/hook_hit_03.wav"
		];
	}

	function onAdded()
	{
		if (!::Legends.Actives.has(this, ::Legends.Active.SsuHook))
		{
			::Legends.Actives.grant(this, ::Legends.Active.SsuHook);
		}
	}

	function onRemoved()
	{
		::Legends.Actives.remove(this, ::Legends.Active.SsuHook);
	}

});

