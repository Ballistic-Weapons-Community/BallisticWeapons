//=============================================================================
// A42Params_BeamEffect.
//
// The values most A42 BeamEffect blocks share (4 blocks in Comp, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class A42Params_BeamEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=8000.000000,Max=8000.000000)
	PenetrateForce=150
	Damage=65.000000
	DamageType=Class'BallisticProV55.DTA42SkrithBeam'
	DamageTypeHead=Class'BallisticProV55.DTA42SkrithBeam'
	DamageTypeArm=Class'BallisticProV55.DTA42SkrithBeam'
	FireSound=(Sound=Sound'BW_Core_WeaponSound.A42.A42-SecFire',Volume=0.800000)
	Recoil=512.000000
	Inaccuracy=(X=128,Y=128)
	MomentumTransfer=80000
	SplashDamage=False
	RecommendSplashDamage=False
	WarnTargetPct=0.500000
	BotRefireRate=0.7
}
