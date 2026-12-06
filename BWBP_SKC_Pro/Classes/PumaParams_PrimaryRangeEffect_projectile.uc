//=============================================================================
// PumaParams_PrimaryRangeEffect_projectile.
//
// The values most Puma PrimaryRangeEffect blocks share (3 blocks in Classic, Comp, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class PumaParams_PrimaryRangeEffect_projectile extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'PumaProjectileRanged'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	Speed=6000.000000
	Damage=55.000000
	DamageRadius=270.000000
	MomentumTransfer=10000.000000
	MuzzleFlashClass=Class'BWBP_SKC_Pro.PlasmaFlashEmitter'
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.PUMA.PUMA-Fire')
	Recoil=512.000000
	Chaos=-1.0
	SplashDamage=True
	RecommendSplashDamage=True
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
}
