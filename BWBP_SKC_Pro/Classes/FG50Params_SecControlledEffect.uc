//=============================================================================
// FG50Params_SecControlledEffect.
//
// The values most FG50 SecControlledEffect blocks share (3 blocks in Classic, Comp, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FG50Params_SecControlledEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=15000.000000,Max=15000.000000)
	DamageType=Class'BWBP_SKC_Pro.DT_FG50Torso'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_FG50Head'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_FG50Limb'
	PenetrateForce=150
	PDamageFactor=0.800000
	WallPDamageFactor=0.800000
	MuzzleFlashClass=Class'BWBP_SKC_Pro.FG50FlashEmitter'
	FlashScaleFactor=1.500000
	Recoil=512.000000
	Chaos=0.5
	PushBackForce=64.000000
	WarnTargetPct=0.600000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.X82.X82-Fire2',Volume=7.100000,Pitch=1.000000,Slot=SLOT_Interact,bNoOverride=False)
}
