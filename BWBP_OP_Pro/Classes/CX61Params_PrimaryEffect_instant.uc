//=============================================================================
// CX61Params_PrimaryEffect_instant.
//
// The values most CX61 PrimaryEffect blocks share (6 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class CX61Params_PrimaryEffect_instant extends InstantEffectParams;

defaultproperties
{
	DamageType=Class'BWBP_OP_Pro.DT_CX61Chest'
	DamageTypeHead=Class'BWBP_OP_Pro.DT_CX61Head'
	DamageTypeArm=Class'BWBP_OP_Pro.DT_CX61Chest'
	PenetrateForce=180
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter'
	FlashScaleFactor=1.6
	Chaos=0.03
	WarnTargetPct=0.200000
	FireSound=(Sound=Sound'BWBP_OP_Sounds.CX61.CX61-Fire',Slot=SLOT_Interact,bNoOverride=False)
}
