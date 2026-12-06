//=============================================================================
// AK490Params_PrimaryEffect.
//
// The values most AK490 PrimaryEffect blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AK490Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=12000.000000,Max=13000.000000)
	DamageType=Class'BWBP_SKC_Pro.DT_AK490Bullet'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_AK490BulletHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_AK490Bullet'
	PenetrateForce=180
	bPenetrate=True
	FlashScaleFactor=0.800000
	WarnTargetPct=0.200000
}
