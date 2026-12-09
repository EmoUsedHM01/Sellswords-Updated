foreach (name in [
	"miasma_flail_bros_hallucinate_event",
	"miasma_flail_company_nightmare_event",
	"miasma_flail_spooks_bro_1_event",
	"miasma_flail_spooks_bro_2_event",
	"miasma_flail_spooks_bro_3_event"
])
{
	::Mod_Sellswords.HooksMod.hook("scripts/events/events/" + name, function ( q ) {

		q.onUpdateScore = @(__original) function()
		{
			local flails = [];

			foreach (bro in this.World.getPlayerRoster().getAll())
			{
				local item = bro.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand);

				if (item != null && item.getID() == "weapon.ssu_legendary_flail")
					flails.push(item);
			}

			foreach (item in this.World.Assets.getStash().getItems())
			{
				if (item != null && item.getID() == "weapon.ssu_legendary_flail")
					flails.push(item);
			}

			foreach (flail in flails)
				flail.m.ID = "weapon.miasma_flail";

			try
			{
				__original();
			}
			catch (error)
			{
				foreach (flail in flails)
					flail.m.ID = "weapon.ssu_legendary_flail";

				throw error;
			}

			foreach (flail in flails)
				flail.m.ID = "weapon.ssu_legendary_flail";
		}

	});
}
