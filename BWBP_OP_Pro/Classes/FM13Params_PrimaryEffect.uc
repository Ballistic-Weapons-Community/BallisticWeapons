//=============================================================================
// FM13Params_PrimaryEffect.
//
// The values most FM13 PrimaryEffect blocks share (8 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FM13Params_PrimaryEffect extends ShotgunEffectParams;

defaultproperties
{
	DamageType=Class'BWBP_OP_Pro.DT_FM13Shotgun'
	DamageTypeHead=Class'BWBP_OP_Pro.DT_FM13ShotgunHead'
	DamageTypeArm=Class'BWBP_OP_Pro.DT_FM13Shotgun'
	Chaos=1.000000
	WarnTargetPct=0.5
}
