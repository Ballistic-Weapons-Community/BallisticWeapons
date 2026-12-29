//=============================================================================
// SRKSmgParams_SecondaryEffect.
//
// The values most SRKSmg SecondaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SRKSmgParams_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_APC_Pro.SHADRACHRifleGrenade'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	Speed=3750.000000
	MaxSpeed=4500.000000
	Damage=65
	DamageRadius=320.000000
	MuzzleFlashClass=Class'BWBP_APC_Pro.SRKSmgAltFlashEmitter'
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.MJ51.MJ51Carbine-GrenLaunch',Volume=2.200000)
	SplashDamage=True
	RecommendSplashDamage=True
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
}
