//=============================================================================
// SkrithStaffParams_SecondaryEffect.
//
// The values most SkrithStaff SecondaryEffect blocks share (3 blocks in Arena, Classic, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SkrithStaffParams_SecondaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=10000.000000,Max=10000.000000)
	Damage=8
	DamageType=Class'BWBP_SWC_Pro.DT_SkrithStaff'
	DamageTypeHead=Class'BWBP_SWC_Pro.DT_SkrithStaffHead'
	DamageTypeArm=Class'BWBP_SWC_Pro.DT_SkrithStaff'
	PenetrateForce=200
	bPenetrate=True
	MuzzleFlashClass=Class'BWBP_SKC_Pro.XM20FlashEmitter'
	FlashScaleFactor=0.100000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.VPR.VPR-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	Recoil=1.000000
	Chaos=0.010000
	BotRefireRate=0.99
	WarnTargetPct=0.2
}
