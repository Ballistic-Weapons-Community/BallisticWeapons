//=============================================================================
// X8Params_PrimaryEffect.
//
// The values most X8 PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class X8Params_PrimaryEffect extends MeleeEffectParams;

defaultproperties
{
	TraceRange=(Min=96.000000,Max=96.000000)
	WaterTraceRange=5000.0
	DamageType=Class'BWBP_SKC_Pro.DTX8Knife'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTX8Knife'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTX8Knife'
	ChargeDamageBonusFactor=1
	PenetrationEnergy=0.000000
	HookStopFactor=1.300000
	HookPullForce=100.000000
	BotRefireRate=0.800000
	WarnTargetPct=0.100000
}
