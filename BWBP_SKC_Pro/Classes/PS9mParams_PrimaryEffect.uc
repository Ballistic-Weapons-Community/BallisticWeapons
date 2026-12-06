//=============================================================================
// PS9mParams_PrimaryEffect.
//
// The values most PS9m PrimaryEffect blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class PS9mParams_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	HeadMult=4.0
	DamageType=Class'BWBP_SKC_Pro.DT_PS9MDart'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_PS9MDartHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_PS9MDart'
	PenetrateForce=150
	MuzzleFlashClass=Class'BWBP_SKC_Pro.VSKSilencedFlash'
	WarnTargetPct=0.200000
}
