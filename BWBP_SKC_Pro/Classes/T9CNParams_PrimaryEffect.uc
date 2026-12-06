//=============================================================================
// T9CNParams_PrimaryEffect.
//
// The values most T9CN PrimaryEffect blocks share (9 blocks in Classic, Comp, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class T9CNParams_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	RangeAtten=0.500000
	DamageType=Class'BWBP_SKC_Pro.DTT9CN'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTT9CNHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTT9CN'
	bPenetrate=True
}
