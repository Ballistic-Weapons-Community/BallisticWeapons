//=============================================================================
// G51Params_PrimarySuppressedEffect.
//
// The values most G51 PrimarySuppressedEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class G51Params_PrimarySuppressedEffect extends InstantEffectParams;

defaultproperties
{
	PenetrationEnergy=32
	DamageType=Class'BWBP_SKC_Pro.DT_G51Assault'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_G51AssaultHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_G51AssaultLimb'
	PenetrateForce=150
	bPenetrate=True
	MuzzleFlashClass=Class'BWBP_SKC_Pro.G51FlashEmitter'
	WarnTargetPct=0.200000
}
