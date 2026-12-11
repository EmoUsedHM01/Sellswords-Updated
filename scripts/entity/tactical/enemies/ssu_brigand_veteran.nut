this.ssu_brigand_veteran <- this.inherit("scripts/entity/tactical/enemies/ssu_brigand", {
	m = {},
	function create()
	{
		this.m.IsVeteran = true;
		this.ssu_brigand.create();
	}

});
