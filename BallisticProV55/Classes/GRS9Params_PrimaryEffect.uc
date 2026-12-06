//=============================================================================
// GRS9Params_PrimaryEffect.
//
// The values most GRS9 PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class GRS9Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	PenetrationEnergy=16
	DamageType=Class'BallisticProV55.DTGRS9Pistol'
	DamageTypeHead=Class'BallisticProV55.DTGRS9PistolHead'
	DamageTypeArm=Class'BallisticProV55.DTGRS9Pistol'
	PenetrateForce=100
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter'
	FlashScaleFactor=2.500000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.Glock.Glk-Fire',Volume=1.200000)
}
