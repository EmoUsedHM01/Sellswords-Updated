::Mod_Sellswords.HooksMod.hook("scripts/scenarios/world/legends_nomad_scenario", function ( q ) {

	q.create = @(__original) function()
	{
		__original();
		local S = ::Mod_Sellswords.Strings.legends_nomad_scenario;
		local desc = ::MSU.String.replace(this.m.Description, S.InterloperOld, S.InterloperNew);
		if (desc.len() >= 4 && desc.slice(-4) == "[/p]")
			desc = desc.slice(0, -4) + "\n" + S.DirtyFighters + "[/p]";
		this.m.Description = desc;
	}

	q.onBuildPerkTree <- function( _background )
	{
		// Nomads already have Throw Sand from their background
		local isNomad = _background.getID() == ::Legends.Backgrounds.getID(::Legends.Background.Nomad);
		this.addScenarioPerk(_background, isNomad ? this.Const.Perks.PerkDefs.FastAdaption : this.Const.Perks.PerkDefs.LegendThrowSand, 0);
	}
});
