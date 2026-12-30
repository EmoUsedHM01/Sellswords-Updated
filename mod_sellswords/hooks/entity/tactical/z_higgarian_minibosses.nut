foreach (script in [
	"enemies/bandit_leader",
	"enemies/legend_robber_baron",
	"enemies/necromancer",
	"enemies/ssu_brigand_captain",
	"humans/assassin",
	"humans/desert_devil",
	"humans/executioner",
	"humans/gladiator",
	"humans/hedge_knight",
	"humans/knight",
	"humans/legend_manhunter_veteran",
	"humans/legend_noble_fencer",
	"humans/noble_greatsword",
	"humans/oathbringer",
	"humans/officer",
	"humans/ssu_abjectgladiator",
	"humans/ssu_bandit_zweihander",
	"humans/ssu_banditleaderwolf",
	"humans/ssu_barbblacksmith",
	"humans/ssu_baron",
	"humans/ssu_desperado",
	"humans/ssu_hashshashin",
	"humans/ssu_hedge_knight",
	"humans/ssu_knight",
	"humans/ssu_knightcommander",
	"humans/ssu_nomad_zweihander",
	"humans/ssu_oathbringer",
	"humans/ssu_sellsword_elite",
	"humans/ssu_sellswordveteran",
	"humans/ssu_sellswordveteran_polearm",
	"humans/ssu_sellswordveteran_tank",
	"humans/swordmaster"
])
{
	::SSU.HooksMod.hook("scripts/entity/tactical/" + script, function ( q ) {

		q.makeMiniboss = @(__original) function()
		{
			if (!__original())
				return false;

			::SSU.Higgarian.replaceNamedWeapon(this);
			return true;
		}

	});
}
