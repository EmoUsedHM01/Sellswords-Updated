::Const.Tactical.Common.onApplyFire = function( _tile, _entity, _killer = null )
{
	if (_entity.getCurrentProperties().IsImmuneToFire)
		return;

	this.Tactical.spawnIconEffect("status_effect_116", _tile, this.Const.Tactical.Settings.SkillIconOffsetX, this.Const.Tactical.Settings.SkillIconOffsetY, this.Const.Tactical.Settings.SkillIconScale, this.Const.Tactical.Settings.SkillIconFadeInDuration, this.Const.Tactical.Settings.SkillIconStayDuration, this.Const.Tactical.Settings.SkillIconFadeOutDuration, this.Const.Tactical.Settings.SkillIconMovement);
	local sounds = [
		"sounds/combat/dlc6/status_on_fire_01.wav",
		"sounds/combat/dlc6/status_on_fire_02.wav",
		"sounds/combat/dlc6/status_on_fire_03.wav"
	];
	this.Sound.play(sounds[this.Math.rand(0, sounds.len() - 1)], this.Const.Sound.Volume.Actor, _entity.getPos());
	local damageMult = 1.0;

	if (_entity.getSkills().hasSkill("racial.schrat") || _entity.getSkills().hasSkill("racial.legend_greenwood_schrat"))
		damageMult = 5.0;

	if (_entity.getSkills().hasSkill("racial.skeleton") || _entity.getSkills().hasSkill("racial.vampire"))
		damageMult = 2.0;

	if (_entity.getSkills().hasSkill("items.firearms_resistance") || _entity.getSkills().hasSkill("racial.serpent"))
		damageMult = 0.66;

	local damage = this.Math.rand(25, 40);
	local hitInfo = clone this.Const.Tactical.HitInfo;
	hitInfo.DamageRegular = damage * damageMult;
	hitInfo.DamageArmor = damage;
	hitInfo.DamageDirect = 0.2;
	hitInfo.BodyPart = this.Const.BodyPart.Body;
	hitInfo.BodyDamageMult = 1.0;
	hitInfo.FatalityChanceMult = 0.0;
	hitInfo.Injuries = this.Const.Injury.Burning;
	hitInfo.IsPlayingArmorSound = false;
	_entity.onDamageReceived(_entity, null, hitInfo);

	if ((!_entity.isAlive() || _entity.isDying()) && !_entity.isPlayerControlled() && (_tile.Properties.Effect == null || _tile.Properties.Effect.IsByPlayer))
		this.updateAchievement("BurnThemAll", 1, 1);
};

local onApplyHolyFlame = ::Const.Tactical.Common.onApplyHolyFlame;
::Const.Tactical.Common.onApplyHolyFlame = function( _tile, _entity, _killer = null )
{
	onApplyHolyFlame(_tile, _entity, _killer);

	if (::Legends.S.isEntityNullOrDead(_entity))
		return;

	local effect = ::Legends.Effects.get(_entity, ::Legends.Effect.LegendConsecrated);

	if (effect != null)
		effect.onSsuHolyFlame();
};

local onApplyMiasma = ::Const.Tactical.Common.onApplyMiasma;
::Const.Tactical.Common.onApplyMiasma = function( _tile, _entity, _killer = null )
{
	local effect = ::Legends.Effects.get(_entity, ::Legends.Effect.SsuLegendaryFlail);

	if (effect == null)
	{
		onApplyMiasma(_tile, _entity, _killer);
		return;
	}

	effect.onMiasma();
};
