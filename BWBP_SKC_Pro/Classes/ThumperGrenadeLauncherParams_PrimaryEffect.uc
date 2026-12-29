//=============================================================================
// ThumperGrenadeLauncherParams_PrimaryEffect.
//
// The values most ThumperGrenadeLauncher PrimaryEffect blocks share (3 blocks in Arena, Classic, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class ThumperGrenadeLauncherParams_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SKC_Pro.ThumperGrenade'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	Speed=3500.000000
	Damage=65
	DamageRadius=384.000000
	MomentumTransfer=100000.000000
	MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.M781.M781-Fire',Volume=3.500000)
	Chaos=0.700000
	SplashDamage=True
	Recoil=56
	RecommendSplashDamage=True
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
}
