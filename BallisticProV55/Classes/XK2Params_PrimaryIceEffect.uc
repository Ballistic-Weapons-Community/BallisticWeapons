//=============================================================================
// XK2Params_PrimaryIceEffect.
//
// The values most XK2 PrimaryIceEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class XK2Params_PrimaryIceEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=4096.000000,Max=4096.000000)
	DamageType=Class'BallisticProV55.DTXK2Freeze'
	DamageTypeHead=Class'BallisticProV55.DTXK2Freeze'
	DamageTypeArm=Class'BallisticProV55.DTXK2Freeze'
	PenetrateForce=150
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter'
	FlashScaleFactor=0.250000
	Chaos=0.050000
	Inaccuracy=(X=96,Y=96)
	FireSound=(Sound=Sound'BW_Core_WeaponSound.A42.A42-Impact',Volume=0.700000,Radius=384.000000,Pitch=1.400000)
}
