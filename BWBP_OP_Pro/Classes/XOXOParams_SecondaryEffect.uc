//=============================================================================
// XOXOParams_SecondaryEffect.
//
// The values most XOXO SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class XOXOParams_SecondaryEffect extends InstantEffectParams;

defaultproperties
{
	DamageType=Class'BWBP_OP_Pro.DTXOXOStream'
	DamageTypeHead=Class'BWBP_OP_Pro.DTXOXOStream'
	DamageTypeArm=Class'BWBP_OP_Pro.DTXOXOStream'
	MuzzleFlashClass=Class'BWBP_OP_Pro.XOXOFlashEmitter'
	Recoil=0.000000
	Chaos=0.000000
	WarnTargetPct=0.200000
}
