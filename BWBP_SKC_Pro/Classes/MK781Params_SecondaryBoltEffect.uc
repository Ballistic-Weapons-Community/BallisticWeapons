//=============================================================================
// MK781Params_SecondaryBoltEffect.
//
// The values most MK781 SecondaryBoltEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MK781Params_SecondaryBoltEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SKC_Pro.MK781PulseProjectile'
	SpawnOffset=(X=20.000000,Y=9.000000,Z=-9.000000)
	HeadMult=1.00
	LimbMult=1.00
	MuzzleFlashClass=Class'BWBP_SKC_Pro.PlasmaFlashEmitter'
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.Autolaser.AutoLaser-Fire')
	Recoil=768.000000
	SplashDamage=True
	RecommendSplashDamage=True
	BotRefireRate=0.300000
}
