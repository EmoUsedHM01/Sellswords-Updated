::SSU.autoBreakFree <- function( _skill, _chance, _rolled = null, _log = null )
{
	local _user = _skill.getContainer().getActor();
	local skillsToCheck = [
		"effects.net", 
		"effects.rooted", 
		"effects.web", 
		"effects.kraken_ensnare", 
		"effects.serpent_ensnare"
	];

	local isRooted = false;
	foreach (id in skillsToCheck)
		if (_user.getSkills().hasSkill(id))
			isRooted = true;

	if (!isRooted)
		return;

	local toHit = ::Math.min(100, _chance);
	local rolled = _rolled != null ? _rolled : ::Math.rand(1, 100);

	if (rolled <= toHit) {
		::Tactical.EventLog.logEx(::SSU.text(_log != null ? _log : ::SSU.Strings.perk_legend_freedom_of_movement.Log1, ::Const.UI.getColorizedEntityName(_user), toHit, rolled));

		local soundFiles = [
			"sounds/combat/break_free_net_01.wav",
			"sounds/combat/break_free_net_02.wav",
			"sounds/combat/break_free_net_03.wav"
		];
		::Sound.play(soundFiles[::Math.rand(0, soundFiles.len() - 1)], ::Const.Sound.Volume.Skill, _user.getTile().Pos);

		_user.getSprite("status_rooted").Visible = false;
		_user.getSprite("status_rooted_back").Visible = false;

		local breakfree = _user.getSkills().getSkillByID("actives.break_free");
		local breakfreeDecal = breakfree != null ? breakfree.m.Decal : "";
		if (breakfreeDecal != "") {
			local ourTile = _user.getTile();
			local candidates = [];

			if (ourTile.Properties.has("IsItemSpawned") || ourTile.IsCorpseSpawned) 
			{
				for (local i = 0; i < ::Const.Direction.COUNT; i++) 
				{
					local tile = ourTile.getNextTile(i);

					if (tile && tile.IsEmpty && !tile.Properties.has("IsItemSpawned") && !tile.IsCorpseSpawned && tile.Level <= ourTile.Level + 1)
						candidates.push(tile);
				}
			}
			else
				candidates.push(ourTile);

			if (candidates.len() != 0) 
			{
				local tileToSpawnAt = candidates[::Math.rand(0, candidates.len() - 1)];
				tileToSpawnAt.spawnDetail(breakfreeDecal);
				tileToSpawnAt.Properties.add("IsItemSpawned");
			}
		}

		_user.setDirty(true);
		local skills = _user.getSkills();
		foreach (id in skillsToCheck)
			skills.removeByID(id);
		skills.removeByID("actives.break_free");
		return true;
	} 
	else 
	{
		::Tactical.EventLog.logEx(::SSU.text(::SSU.Strings.perk_legend_freedom_of_movement.Log2, ::Const.UI.getColorizedEntityName(_user), toHit, rolled));

		if (_skill.m.SoundOnMiss.len() != 0)
			::Sound.play(_skill.m.SoundOnMiss[::Math.rand(0, _skill.m.SoundOnMiss.len() - 1)], ::Const.Sound.Volume.Skill, _user.getTile().Pos);
	}
}

::SSU.dodgeRooting <- function( _effect )
{
	local actor = _effect.getContainer().getActor();
	if (!actor.getSkills().hasSkill("perk.legend_freedom_of_movement"))
		return;

	local chance = actor.getBaseProperties().RangedDefense;
	local rolled = ::Math.rand(1, 100);
	if (rolled > chance)
		return;

	::Time.scheduleEvent(::TimeUnit.Virtual, 1, function( _tag ) {
		if (::MSU.isNull(_tag.Effect) || ::MSU.isNull(_tag.Effect.getContainer()) || !_tag.Effect.getContainer().getActor().isAlive())
			return;

		::SSU.autoBreakFree(_tag.Effect, _tag.Chance, _tag.Rolled, ::SSU.Strings.perk_legend_freedom_of_movement.Log3);
	}, { Effect = ::WeakTableRef(_effect), Chance = chance, Rolled = rolled });
}

::SSU.HooksMod.hook("scripts/skills/perks/perk_legend_freedom_of_movement", function ( q ) {

	q.create = @(__original) function()
	{
		__original();

		local attacks = [
			::Legends.Actives.getID(::Legends.Active.Lunge),
			::Legends.Actives.getID(::Legends.Active.LegendStrafingRun),
			::Legends.Actives.getID(::Legends.Active.LegendIntoTheFray)
		];
		this.m.Skills = this.m.Skills.filter(@(_, _id) attacks.find(_id) == null);
	}

});
