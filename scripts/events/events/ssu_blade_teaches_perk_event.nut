this.ssu_blade_teaches_perk_event <- this.inherit("scripts/events/event", {
	m = {
		Teacher = null,
		Student = null,
		Perks = [],
		Chosen = null
	},
	function create()
	{
		this.m.ID = "event.ssu_blade_teaches_perk";
		this.m.Title = ::SSU.Strings.ssu_blade_teaches_perk_event.Title;
		this.m.Cooldown = 30.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = ::SSU.Strings.ssu_blade_teaches_perk_event.Text1,
			Image = "",
			List = [],
			Characters = [],
			Options = [],
			function start( _event )
			{
				this.Characters.push(_event.m.Teacher.getImagePath());
				this.Characters.push(_event.m.Student.getImagePath());
				this.Options = [];

				foreach (def in _event.m.Perks)
				{
					local perk = def;
					this.Options.push({
						Text = ::SSU.text(::SSU.Strings.ssu_blade_teaches_perk_event.OptionTeach, ::Const.Perks.PerkDefObjects[perk].Name),
						function getResult( _event )
						{
							_event.m.Chosen = perk;
							return "B";
						}
					});
				}

				this.Options.push({
					Text = ::SSU.Strings.ssu_blade_teaches_perk_event.OptionDecline,
					function getResult( _event )
					{
						return 0;
					}
				});
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = ::SSU.Strings.ssu_blade_teaches_perk_event.Text2,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::SSU.Strings.ssu_blade_teaches_perk_event.OptionDone,
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				local student = _event.m.Student;
				local def = ::Const.Perks.PerkDefObjects[_event.m.Chosen];
				this.Characters.push(_event.m.Teacher.getImagePath());
				this.Characters.push(student.getImagePath());

				student.getBackground().addPerk(_event.m.Chosen, 3, false);

				if (!student.getSkills().hasSkill(def.ID))
					student.getSkills().add(::new(def.Script));

				student.getFlags().set("SsuBladeTaughtPerk", true);
				student.improveMood(0.5, ::SSU.text(::SSU.Strings.ssu_blade_teaches_perk_event.MoodStudent, _event.m.Teacher.getName()));
				_event.m.Teacher.improveMood(1.0, ::SSU.text(::SSU.Strings.ssu_blade_teaches_perk_event.MoodTeacher, student.getName()));
				this.List.push({
					id = 16,
					icon = def.Icon,
					text = ::SSU.text(::SSU.Strings.ssu_blade_teaches_perk_event.Learns, student.getName(), def.Name)
				});
			}

		});
	}

	function onUpdateScore()
	{
		if (!::SSU.Blade.isOrigin())
			return;

		local brothers = this.World.getPlayerRoster().getAll();
		local teachers = brothers.filter(@(_, _bro) !::Legends.Traits.has(_bro, ::Legends.Trait.Player) && ::SSU.Blade.isSwordmaster(_bro));
		local students = brothers.filter(@(_, _bro) !::SSU.Blade.isSwordmaster(_bro) && _bro.getSkills().hasSkill("perk.mastery.sword") && !_bro.getFlags().has("SsuBladeTaughtPerk"));

		if (teachers.len() == 0 || students.len() == 0)
			return;

		local student = students[this.Math.rand(0, students.len() - 1)];
		local perks = [];

		foreach (def in [::Const.Perks.PerkDefs.SsuBoxstep, ::Const.Perks.PerkDefs.SsuZornhau, ::Const.Perks.PerkDefs.SsuAblauffen])
		{
			if (!student.getSkills().hasSkill(::Const.Perks.PerkDefObjects[def].ID))
				perks.push(def);
		}

		if (perks.len() == 0)
			return;

		this.m.Teacher = teachers[this.Math.rand(0, teachers.len() - 1)];
		this.m.Student = student;
		this.m.Perks = perks;
		this.m.Score = 50;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"teacher",
			this.m.Teacher.getName()
		]);
		_vars.push([
			"student",
			this.m.Student.getName()
		]);
	}

	function onClear()
	{
		this.m.Teacher = null;
		this.m.Student = null;
		this.m.Perks = [];
		this.m.Chosen = null;
	}

});
