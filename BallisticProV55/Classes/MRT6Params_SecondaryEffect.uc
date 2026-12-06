//=============================================================================
// MRT6Params_SecondaryEffect.
//
// The values most MRT6 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MRT6Params_SecondaryEffect extends ShotgunEffectParams;

defaultproperties
{
	TracerClass=Class'BallisticProV55.TraceEmitter_MRTsix'
	ImpactManager=Class'BallisticProV55.IM_Shell'
	DamageType=Class'BallisticProV55.DTMRT6Shotgun'
	DamageTypeHead=Class'BallisticProV55.DTMRT6ShotgunHead'
	DamageTypeArm=Class'BallisticProV55.DTMRT6Shotgun'
	PenetrateForce=100
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.MRT6FlashEmitter'
	FlashScaleFactor=1.200000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.MRT6.MRT6SingleFire')
}
