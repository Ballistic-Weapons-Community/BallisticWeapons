//=============================================================================
// FMPParams_CorrosivePrimaryEffect.
//
// The values most FMP CorrosivePrimaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FMPParams_CorrosivePrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=9000.000000,Max=9000.000000)
	RangeAtten=0.700000
	DamageType=Class'BWBP_SKC_Pro.DT_MP40_Corrosive'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_MP40Head_Corrosive'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_MP40_Corrosive'
	MuzzleFlashClass=Class'BallisticProV55.A500FlashEmitter'
	FlashScaleFactor=0.400000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.MP40.MP40-AcidFire',Volume=1.100000)
	Recoil=70.000000
	Chaos=0.030000
}
