//=============================================================================
// MG36Params_PrimaryEffect.
//
// The values most MG36 PrimaryEffect blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MG36Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	DamageType=Class'BWBP_SKC_Pro.DT_MG36Assault'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_MG36AssaultHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_MG36Assault'
	MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter'
	WarnTargetPct=0.200000
}
