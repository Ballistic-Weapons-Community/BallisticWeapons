//=============================================================================
// RCS715Params_PrimaryEffect_shotgun.
//
// The values most RCS715 PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RCS715Params_PrimaryEffect_shotgun extends ShotgunEffectParams;

defaultproperties
{
	TracerClass=Class'BWBP_OP_Pro.TraceEmitter_RCSShotgun'
	ImpactManager=Class'BallisticProV55.IM_Shell'
	DamageType=Class'BWBP_OP_Pro.DT_RCS715Shotgun'
	DamageTypeHead=Class'BWBP_OP_Pro.DT_RCS715ShotgunHead'
	DamageTypeArm=Class'BWBP_OP_Pro.DT_RCS715Shotgun'
	PenetrateForce=100
	bPenetrate=True
	FlashScaleFactor=1.000000
	Chaos=0.500000
	WarnTargetPct=0.500000
}
