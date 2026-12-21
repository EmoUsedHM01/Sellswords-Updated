::SSU.HooksMod.hook("scripts/events/events/swordmaster_teaches_event", function ( q ) {

	q.onUpdateScore = @(__original) function()
	{
		__original();

		if (!::SSU.Blade.isOrigin())
			return;

		local brothers = ::World.getPlayerRoster().getAll();

		if (brothers.len() < 3)
			return;

		local teachers = brothers.filter(@(_, _bro) !::Legends.Traits.has(_bro, ::Legends.Trait.Player) && _bro.getLevel() >= 4 && ::SSU.Blade.isSwordmaster(_bro));
		local students = brothers.filter(@(_, _bro) _bro.getLevel() >= 3 && !_bro.getFlags().has("taughtBySwordmaster") && !::SSU.Blade.isSwordmaster(_bro));

		if (teachers.len() == 0 || students.len() == 0)
			return;

		this.m.Student = students[::Math.rand(0, students.len() - 1)];
		this.m.Teacher = teachers[::Math.rand(0, teachers.len() - 1)];
		this.m.Score = ::Math.max(this.m.Score, teachers.len() * 4);
	}

});
