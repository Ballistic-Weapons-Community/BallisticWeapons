//=============================================================================
// MX32Params_PrimaryEffect.
//
// The values most MX32 PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MX32Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	PenetrationEnergy=32
	DamageType=Class'BWBP_OP_Pro.DTMX32Primary'
	DamageTypeHead=Class'BWBP_OP_Pro.DTMX32PrimaryHead'
	DamageTypeArm=Class'BWBP_OP_Pro.DTMX32PrimaryLimb'
	PenetrateForce=150
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter'
	Chaos=0.03
	WarnTargetPct=0.200000
	FireSound=(Sound=Sound'BWBP_OP_Sounds.MX32.MX32-Fire',Volume=1.500000,Slot=SLOT_Interact,bNoOverride=False)
}
