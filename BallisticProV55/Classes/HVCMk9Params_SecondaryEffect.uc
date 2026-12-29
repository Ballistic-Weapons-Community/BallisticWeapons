//=============================================================================
// HVCMk9Params_SecondaryEffect.
//
// The values most HVCMk9 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class HVCMk9Params_SecondaryEffect extends InstantEffectParams;

defaultproperties
{
	DamageType=Class'BallisticProV55.DT_HVCRedLightning'
	DamageTypeHead=Class'BallisticProV55.DT_HVCRedLightning'
	DamageTypeArm=Class'BallisticProV55.DT_HVCRedLightning'
	MuzzleFlashClass=Class'BallisticProV55.HVCMk9RedMuzzleFlash'
	Recoil=96.000000
	PushbackForce=1600.000000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.LightningGun.LG-SecFire',Volume=0.900000)
}
