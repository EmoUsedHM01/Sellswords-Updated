foreach (background in [
	"legend_lone_wolf_background",
	"legend_man_at_arms_background",
	"legend_shieldmaiden_background",
	"retired_soldier_background",
	"militia_background",
	"nomad_background",
	"paladin_background",
	"raider_background",
	"sellsword_background",
	"gladiator_background"
])
{
	::SSU.HooksMod.hook("scripts/skills/backgrounds/" + background, function ( q ) {

		q.create = @(__original) function()
		{
			__original();

			if (this.m.PerkTreeDynamic == null)
				return;

			if (!("Traits" in this.m.PerkTreeDynamic))
				this.m.PerkTreeDynamic.Traits <- [];

			if (this.m.PerkTreeDynamic.Traits.find(::Const.Perks.TrainedTree) == null)
				this.m.PerkTreeDynamic.Traits.push(::Const.Perks.TrainedTree);
		}
	});
}
