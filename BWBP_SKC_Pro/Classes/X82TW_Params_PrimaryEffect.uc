//=============================================================================
// X82TW_Params_PrimaryEffect.
//
// The values most X82TW_ PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class X82TW_Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=30000.000000,Max=30000.000000)
	DamageType=Class'BWBP_SKC_Pro.DT_X82Torso'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_X82Head'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_X82Torso'
	PenetrateForce=450
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.M925FlashEmitter'
	Recoil=768.000000
	PushbackForce=0.000000
	Chaos=0.500000
}
