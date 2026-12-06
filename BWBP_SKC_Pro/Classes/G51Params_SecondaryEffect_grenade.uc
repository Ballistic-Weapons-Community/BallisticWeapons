//=============================================================================
// G51Params_SecondaryEffect_grenade.
//
// The values most G51 SecondaryEffect blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class G51Params_SecondaryEffect_grenade extends GrenadeEffectParams;

defaultproperties
{
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	ImpactDamage=100
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.MJ51.MJ51Carbine-GrenLaunch',Volume=2.200000)
	SplashDamage=True
	RecommendSplashDamage=True
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
}
