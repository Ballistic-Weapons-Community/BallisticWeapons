//=============================================================================
// RGPXParams_PrimaryEffect.
//
// The values most RGPX PrimaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RGPXParams_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_JCF_Pro.RGPXRocket'
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-3.000000)
	Speed=5000.000000
	MaxSpeed=17500.000000
	AccelSpeed=18000.000000
	MomentumTransfer=100000.000000
	MuzzleFlashClass=Class'BWBP_JCF_Pro.RGPXFlashEmitter'
	FlashScaleFactor=0.250000
	FireSound=(Sound=Sound'BWBP_JCF_Sounds.RGX.RGX_Fire',Volume=1.500000)
	Recoil=256.000000
	RecommendSplashDamage=True
	BotRefireRate=0.500000
	WarnTargetPct=0.300000
}
