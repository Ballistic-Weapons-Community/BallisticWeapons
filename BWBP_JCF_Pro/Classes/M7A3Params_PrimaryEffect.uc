//=============================================================================
// M7A3Params_PrimaryEffect.
//
// The values most M7A3 PrimaryEffect blocks share (12 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M7A3Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	DamageType=Class'BWBP_JCF_Pro.DTM7A3Rifle'
	DamageTypeHead=Class'BWBP_JCF_Pro.DTM7A3RifleHead'
	DamageTypeArm=Class'BWBP_JCF_Pro.DTM7A3Rifle'
	bPenetrate=True
	WarnTargetPct=0.200000
}
