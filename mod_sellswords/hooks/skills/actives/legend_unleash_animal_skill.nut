::SSU.HooksMod.hook("scripts/skills/actives/legend_unleash_animal_skill", function ( q ) {

	// adds the SSU hound bonuses on top of what Legends gives the animal
	q.addAnimalSkills = @( __original ) function ( _entity )
	{
		__original(_entity);

		::SSU.HookHelper.addHoundBonuses(this.getContainer().getActor(), _entity);
	}
});
