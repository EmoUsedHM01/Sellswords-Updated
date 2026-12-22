this.ssu_tactical_oasis_paradise <- this.inherit("scripts/mapgen/tactical_template", {
	m = {},
	function init()
	{
		this.m.Name = "tactical.ssu_oasis_paradise";
		this.m.MinX = 32;
		this.m.MinY = 32;
	}

	function fill( _rect, _properties, _pass = 1 )
	{
		local water = this.MapGen.get("tactical.tile.desert6");
		local grass = this.MapGen.get("tactical.tile.desert4");
		local oasisSand = this.MapGen.get("tactical.tile.desert7_oasis");
		local sand = [
			this.MapGen.get("tactical.tile.desert1"),
			this.MapGen.get("tactical.tile.desert2"),
			this.MapGen.get("tactical.tile.desert7")
		];

		for (local x = _rect.X; x < _rect.X + _rect.W; ++x)
		{
			for (local y = _rect.Y; y < _rect.Y + _rect.H; ++y)
			{
				local tile = this.Tactical.getTileSquare(x, y);
				local shore = x - y / 3 % 2;
				local template;

				if (shore <= 13)
					template = water;
				else if (shore <= 15)
					template = grass;
				else if (shore <= 17)
					template = oasisSand;
				else
					template = sand[this.Math.rand(0, sand.len() - 1)];

				local rect = {
					X = x,
					Y = y,
					W = 1,
					H = 1,
					IsEmpty = x >= 9 && x <= 26 && y >= 6 && y <= 26 || this.Math.rand(1, 100) <= 50
				};
				template.fill(rect, _properties, 1);
				template.fill(rect, _properties, 2);

				if (x <= 17)
					tile.Level = 0;
				else if (x == 18)
					tile.Level = 1;
				else if (x <= 20)
					tile.Level = 2;
				else
					tile.Level = 3;
			}
		}

		this.makeBordersImpassable(_rect);
	}

});
