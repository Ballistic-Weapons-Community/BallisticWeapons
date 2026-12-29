//=============================================================================
// PumaParams_PrimaryShieldEffect.
//
// The values most Puma PrimaryShieldEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class PumaParams_PrimaryShieldEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'PumaProjectileClose'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	Speed=6000.000000
	SpreadMode=FSM_Rectangle
	MuzzleFlashClass=Class'BWBP_SKC_Pro.PlasmaFlashEmitter'
	FlashScaleFactor=0.700000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.PUMA.PUMA-Fire')
	Recoil=512.000000
	SplashDamage=True
	RecommendSplashDamage=True
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
}
