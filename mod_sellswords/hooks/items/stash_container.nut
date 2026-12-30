::SSU.HooksMod.hook("scripts/items/stash_container", function ( q ) {

	q.onDeserialize = @(__original) function( _in )
	{
		__original(_in);

		foreach (i, item in this.m.Items)
		{
			if (item == null)
				continue;

			local replacement = ::SSU.LegacyItems.getReplacement(item);

			if (replacement != null)
				this.m.Items[i] = replacement;
		}
	}

});
