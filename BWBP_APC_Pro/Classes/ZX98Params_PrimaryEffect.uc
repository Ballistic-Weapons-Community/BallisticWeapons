//=============================================================================
// ZX98Params_PrimaryEffect.
//
// The values most ZX98 PrimaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class ZX98Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	DamageType=Class'BWBP_APC_Pro.DTZX98Rifle'
	DamageTypeHead=Class'BWBP_APC_Pro.DTZX98RifleHead'
	DamageTypeArm=Class'BWBP_APC_Pro.DTZX98Rifle'
	bPenetrate=True
	MuzzleFlashClass=Class'BWBP_APC_Pro.ZX98FlashEmitter'
	FlashScaleFactor=0.500000
	Chaos=0.032000
	WarnTargetPct=0.200000
	FireSound=(Sound=Sound'BWBP_APC_Sounds.ZX98.ZX98-Fire',Volume=1.600000,Slot=SLOT_Interact,bNoOverride=False)
}
