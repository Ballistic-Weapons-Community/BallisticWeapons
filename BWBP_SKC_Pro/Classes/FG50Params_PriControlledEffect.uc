//=============================================================================
// FG50Params_PriControlledEffect.
//
// The values most FG50 PriControlledEffect blocks share (5 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FG50Params_PriControlledEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=15000.000000,Max=15000.000000)
	DamageType=Class'BWBP_SKC_Pro.DT_FG50Torso'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_FG50Head'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_FG50Limb'
	PenetrateForce=150
	PDamageFactor=0.800000
	WallPDamageFactor=0.800000
	MuzzleFlashClass=Class'BWBP_SKC_Pro.FG50FlashEmitter'
	FlashScaleFactor=1.000000
	Chaos=0.070000
	WarnTargetPct=0.400000
}
