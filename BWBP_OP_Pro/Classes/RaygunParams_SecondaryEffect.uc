//=============================================================================
// RaygunParams_SecondaryEffect.
//
// The values most Raygun SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RaygunParams_SecondaryEffect extends InstantEffectParams;

defaultproperties
{
	DamageType=Class'BWBP_OP_Pro.DTRaygunCharged'
	DamageTypeHead=Class'BWBP_OP_Pro.DTRaygunCharged'
	DamageTypeArm=Class'BWBP_OP_Pro.DTRaygunCharged'
	MuzzleFlashClass=Class'BWBP_OP_Pro.RaygunMuzzleFlash'
	FlashScaleFactor=4.000000
	Recoil=960.000000
	Chaos=0.320000
	BotRefireRate=0.250000
	WarnTargetPct=0.500000
	FireSound=(Sound=Sound'BWBP_OP_Sounds.Raygun.Raygun-FireBig',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
}
