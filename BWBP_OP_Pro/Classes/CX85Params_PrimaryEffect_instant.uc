//=============================================================================
// CX85Params_PrimaryEffect_instant.
//
// The values most CX85 PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class CX85Params_PrimaryEffect_instant extends InstantEffectParams;

defaultproperties
{
	PenetrationEnergy=32
	DamageType=Class'BWBP_OP_Pro.DTCX85Bullet'
	DamageTypeHead=Class'BWBP_OP_Pro.DTCX85BulletHead'
	DamageTypeArm=Class'BWBP_OP_Pro.DTCX85Bullet'
	PenetrateForce=150
	bPenetrate=True
	WarnTargetPct=0.200000
}
