//=============================================================================
// FMPParams_PrimaryEffect.
//
// The values most FMP PrimaryEffect blocks share (6 blocks in Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FMPParams_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	DecayRange=(Min=0.0,Max=0.0)
	DamageType=Class'BWBP_SKC_Pro.DT_MP40Chest'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_MP40Head'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_MP40Chest'
	bPenetrate=True
	PenetrationEnergy=16.000000
	FlashScaleFactor=0.900000
}
