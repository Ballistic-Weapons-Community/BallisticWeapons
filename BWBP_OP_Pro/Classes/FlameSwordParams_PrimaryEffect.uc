//=============================================================================
// FlameSwordParams_PrimaryEffect.
//
// The values most FlameSword PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FlameSwordParams_PrimaryEffect extends MeleeEffectParams;

defaultproperties
{
	TraceRange=(Min=165.000000,Max=165.000000)
	Fatigue=0.150000
	DamageType=Class'BWBP_OP_Pro.DT_FlameSwordChest'
	DamageTypeHead=Class'BWBP_OP_Pro.DT_FlameSwordHead'
	DamageTypeArm=Class'BWBP_OP_Pro.DT_FlameSwordChest'
	BotRefireRate=0.800000
	WarnTargetPct=0.800000
	FireSound=(Sound=Sound'BWBP_OP_Sounds.FlameSword.FlameSword-Swing',Volume=1.000000,Radius=48.000000,batten=false)
}
