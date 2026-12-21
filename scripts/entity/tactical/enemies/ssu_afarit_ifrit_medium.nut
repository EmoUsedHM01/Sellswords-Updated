this.ssu_afarit_ifrit_medium <- this.inherit("scripts/entity/tactical/enemies/ssu_afarit_ifrit", {
	m = {},
	function create()
	{
		this.ssu_afarit_ifrit.create();
	}

	function onInit()
	{
		this.ssu_afarit_ifrit.onInit();
		this.grow(true);
	}

});
