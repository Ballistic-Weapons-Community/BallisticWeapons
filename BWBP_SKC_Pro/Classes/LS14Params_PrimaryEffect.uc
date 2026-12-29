//=============================================================================
// LS14Params_PrimaryEffect.
//
// The values most LS14 PrimaryEffect blocks share (15 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class LS14Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=1500000.000000,Max=1500000.000000)
	DamageType=Class'BWBP_SKC_Pro.DTLS14Body'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTLS14Head'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTLS14Limb'
	PenetrateForce=400
	bPenetrate=True
	MuzzleFlashClass=Class'BWBP_SKC_Pro.LS14FlashEmitter'
	FlashScaleFactor=0.400000
	BotRefireRate=1.050000
	WarnTargetPct=0.050000
}
