//=============================================================================
// XMK5Params_PrimaryEffect.
//
// The values most XMK5 PrimaryEffect blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class XMK5Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	DamageType=Class'BallisticProV55.DTXMK5SubMachinegun'
	DamageTypeHead=Class'BallisticProV55.DTXMK5SubMachinegunHead'
	DamageTypeArm=Class'BallisticProV55.DTXMK5SubMachinegun'
	PenetrateForce=175
	bPenetrate=True
	FlashScaleFactor=0.800000
	WarnTargetPct=0.200000
}
