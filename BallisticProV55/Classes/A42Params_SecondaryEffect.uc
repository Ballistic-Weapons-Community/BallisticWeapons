//=============================================================================
// A42Params_SecondaryEffect.
//
// The values most A42 SecondaryEffect blocks share (3 blocks in Classic, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class A42Params_SecondaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=8000.000000,Max=8000.000000)
	WaterTraceRange=5000.0
	DecayRange=(Min=0.0,Max=0.0)
	Damage=65.0
	HeadMult=1.6
	LimbMult=0.4
	DamageType=Class'BallisticProV55.DTA42SkrithBeam'
	DamageTypeHead=Class'BallisticProV55.DTA42SkrithBeam'
	DamageTypeArm=Class'BallisticProV55.DTA42SkrithBeam'
	PenetrationEnergy=32.000000
	PenetrateForce=150
	PDamageFactor=0.6
	WallPDamageFactor=0.4
	SpreadMode=FSM_Rectangle
	MuzzleFlashClass=Class'BallisticProV55.A42FlashEmitter'
	Recoil=84.000000
	Chaos=0.010000
	Inaccuracy=(X=128,Y=128)
	WarnTargetPct=0.300000
}
