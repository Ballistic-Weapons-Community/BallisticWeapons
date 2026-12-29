//=============================================================================
// MJ51Params_SecondaryEffect.
//
// The values most MJ51 SecondaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MJ51Params_SecondaryEffect extends GrenadeEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_APC_Pro.MJ51Grenade_HE'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	Speed=3750.000000
	MaxSpeed=4500.000000
	Damage=120
	ImpactDamage=150
	DamageRadius=1024.000000
	MuzzleFlashClass=Class'BWBP_SKC_Pro.G51AltFlashEmitter'
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.MJ51.MJ51Carbine-GrenLaunch',Volume=2.200000)
	SplashDamage=True
	RecommendSplashDamage=True
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
}
