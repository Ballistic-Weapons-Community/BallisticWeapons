//=============================================================================
// AR23Params_PrimaryEffect.
//
// The values most AR23 PrimaryEffect blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AR23Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=12000.000000,Max=15000.000000)
	WaterTraceRange=12000.0
	DamageType=Class'BWBP_SKC_Pro.DT_AR23HR'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_AR23HRHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_AR23HR'
	bPenetrate=True
	PushbackForce=250.000000
	SpreadMode=FSM_Rectangle
	FlashScaleFactor=0.500000
	Recoil=1024.000000
	WarnTargetPct=0.200000
}
