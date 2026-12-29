//=============================================================================
// BRINKAssaultRifleParams_PrimaryEffect.
//
// The values most BRINKAssaultRifle PrimaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class BRINKAssaultRifleParams_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=15000.000000,Max=15000.000000)
	DamageType=Class'BWBP_SWC_Pro.DTBRINKAssault'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTBRINKAssaultHead'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTBRINKAssault'
	PenetrateForce=150
	MuzzleFlashClass=Class'BWBP_SWC_Pro.BRINKFlashEmitter'
	FlashScaleFactor=0.500000
	FireSound=(Sound=Sound'BWBP_SWC_Sounds.BR1NK.BR1NK-Fire',Volume=1.000000,Slot=SLOT_Interact,bNoOverride=False)
	Recoil=140.000000
	Chaos=0.02000
	WarnTargetPct=0.200000
}
