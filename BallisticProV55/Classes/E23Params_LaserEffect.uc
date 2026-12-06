//=============================================================================
// E23Params_LaserEffect.
//
// The values most E23 LaserEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class E23Params_LaserEffect extends InstantEffectParams;

defaultproperties
{
	DamageType=Class'BallisticProV55.DTVPRLaser'
	DamageTypeHead=Class'BallisticProV55.DTVPRLaserHead'
	DamageTypeArm=Class'BallisticProV55.DTVPRLaser'
	PenetrateForce=200
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.E23FlashEmitter'
	FlashScaleFactor=0.750000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.VPR.VPR-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
}
