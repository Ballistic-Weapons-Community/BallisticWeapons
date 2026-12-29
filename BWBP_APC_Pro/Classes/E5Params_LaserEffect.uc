//=============================================================================
// E5Params_LaserEffect.
//
// The values most E5 LaserEffect blocks share (3 blocks in Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class E5Params_LaserEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=10000.000000,Max=10000.000000)
	WaterTraceRange=5000
	Damage=11.000000
	HeadMult=1.5f
	LimbMult=0.5f
	DamageType=Class'BWBP_APC_Pro.DTE5Laser'
	DamageTypeHead=Class'BWBP_APC_Pro.DTE5LaserHead'
	DamageTypeArm=Class'BWBP_APC_Pro.DTE5Laser'
	PenetrateForce=200
	bPenetrate=True
	MuzzleFlashClass=Class'BWBP_APC_Pro.E5FlashEmitter'
	FlashScaleFactor=0.750000
	Chaos=0.000000
	Recoil=0
	FireSound=(Sound=Sound'BW_Core_WeaponSound.VPR.VPR-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	WarnTargetPct=0.2
}
