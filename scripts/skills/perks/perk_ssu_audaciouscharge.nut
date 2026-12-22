this.perk_ssu_audaciouscharge <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.SsuAudaciouscharge);
	}

	function onAdded()
	{
		if (!::Legends.Actives.has(this, ::Legends.Active.SsuCharge))
			::Legends.Actives.grant(this, ::Legends.Active.SsuCharge);

		// taking the perk adds Furinkazan to the perk tree, in the same row as the Fast tree has it
		if (!this.m.IsNew)
			return;

		local actor = this.getContainer().getActor();
		if (actor.isPlayerControlled() && actor.getBackground() != null)
			actor.getBackground().addPerk(::Const.Perks.PerkDefs.SsuFurinkazan, 4);
	}

	function onRemoved()
	{
		::Legends.Actives.remove(this, ::Legends.Active.SsuCharge);
	}

	function onSerialize( _out )
	{
		this.skill.onSerialize(_out);
	}

	function onDeserialize( _in )
	{
		this.skill.onDeserialize(_in);
	}	

});