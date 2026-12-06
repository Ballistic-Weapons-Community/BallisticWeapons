//=============================================================================
// FMPParams_IncPrimaryEffect.
//
// The values most FMP IncPrimaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FMPParams_IncPrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=9000.000000,Max=9000.000000)
	RangeAtten=0.700000
	DamageType=Class'BWBP_SKC_Pro.DT_MP40_Incendiary'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_MP40Head_Incendiary'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_MP40_Incendiary'
	PenetrateForce=150
	MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter'
	FlashScaleFactor=1.100000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.MP40.MP40-HotFire',Volume=1.600000)
	Recoil=512.000000
	Chaos=0.030000
}
