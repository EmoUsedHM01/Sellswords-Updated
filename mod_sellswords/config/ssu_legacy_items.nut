// Items whose script was moved, swapped for the new script when a save is loaded
::SSU.LegacyItems <- {
	Scripts = {},

	function getReplacement( _item )
	{
		if (!(_item.ClassNameHash in this.Scripts))
			return null;

		local item = ::new(this.Scripts[_item.ClassNameHash]);

		foreach (key, value in _item.m)
			item.m[key] = value;

		return item;
	}
};

foreach (name in [
	"axe",
	"cleaver",
	"crossbow",
	"dagger",
	"flail",
	"hammer",
	"sling",
	"spear",
	"sword"
])
{
	::SSU.LegacyItems.Scripts[::IO.scriptHashByFilename("scripts/items/weapons/special/ssu_legendary_" + name)] <- "scripts/items/weapons/legendary/ssu_legendary_" + name;
}
