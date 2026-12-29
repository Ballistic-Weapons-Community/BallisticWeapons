//=============================================================================
// RGPXParams_SecondaryEffect.
//
// The values most RGPX SecondaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RGPXParams_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_JCF_Pro.RGPXFlakGrenade'
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-3.000000)
	Speed=1800.000000
	MaxSpeed=3000.000000
	AccelSpeed=18000.000000
	Damage=40
	MomentumTransfer=100000.000000
	MuzzleFlashClass=Class'BWBP_JCF_Pro.RGPXFlashEmitter'
	FlashScaleFactor=0.250000
	FireSound=(Sound=Sound'BWBP_JCF_Sounds.RGX.RGX_FireFlak',Volume=1.800000)
	Recoil=256.000000
	RecommendSplashDamage=True
	BotRefireRate=0.500000
	WarnTargetPct=0.300000
}
