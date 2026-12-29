//=============================================================================
// TridentMachinegunParams_PrimaryEffect.
//
// The values most TridentMachinegun PrimaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class TridentMachinegunParams_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=15000.000000,Max=15000.000000)
	RangeAtten=0.35
	Damage=20
	DamageType=Class'BWBP_APC_Pro.DTTridentMG'
	DamageTypeHead=Class'BWBP_APC_Pro.DTTridentMGHead'
	DamageTypeArm=Class'BWBP_APC_Pro.DTTridentMG'
	PenetrateForce=150
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.M353FlashEmitter'
	FlashScaleFactor=0.700000
	Recoil=96.000000
	WarnTargetPct=0.200000
	FireSound=(Sound=Sound'BWBP_APC_Sounds.CruMG.MG-Fire',Volume=1.400000,Slot=SLOT_Interact,bNoOverride=False)
}
