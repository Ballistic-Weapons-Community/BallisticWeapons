//=============================================================================
// BOGPParams_GrenadeEffect.
//
// The values most BOGP GrenadeEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class BOGPParams_GrenadeEffect extends GrenadeEffectParams;

defaultproperties
{
	ProjectileClass=Class'BallisticProV55.BOGPGrenade'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
	FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.BOGP.BOGP_Fire',Volume=1.750000)
	SplashDamage=True
	RecommendSplashDamage=True
	WarnTargetPct=0.300000
	BotRefireRate=0.300000
}
