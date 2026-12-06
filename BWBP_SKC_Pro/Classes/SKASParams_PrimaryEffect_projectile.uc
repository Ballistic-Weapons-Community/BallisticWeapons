//=============================================================================
// SKASParams_PrimaryEffect_projectile.
//
// The values most SKAS PrimaryEffect blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SKASParams_PrimaryEffect_projectile extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SKC_Pro.SKASRocket'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	MomentumTransfer=30000.000000
	RadiusFallOffType=RFO_Linear
	MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
	FlashScaleFactor=1.000000
	SplashDamage=True
	RecommendSplashDamage=True
	BotRefireRate=0.900000
	WarnTargetPct=0.100000
}
