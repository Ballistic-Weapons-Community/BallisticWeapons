//=============================================================================
// CoachParams_PrimaryEffect_grenade.
//
// The values most Coach PrimaryEffect blocks share (3 blocks in Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class CoachParams_PrimaryEffect_grenade extends GrenadeEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SKC_Pro.CoachGunRocket'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	Speed=2000.000000
	MaxSpeed=35000.000000
	DamageRadius=180.000000
	MomentumTransfer=30000.000000
	MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.Bulldog.Misc.GL-Fire',Volume=1.100000)
	Recoil=1462.000000
	Chaos=-1.0
	Inaccuracy=(X=20,Y=20)
	SplashDamage=True
	RecommendSplashDamage=True
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
}
