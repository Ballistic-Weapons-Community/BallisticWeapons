//=============================================================================
// SX45Params_StandardPrimaryEffect.
//
// The values most SX45 StandardPrimaryEffect blocks share (4 blocks in Comp, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SX45Params_StandardPrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=4000.000000,Max=4000.000000)
	LimbMult=0.75f
	DamageType=Class'BWBP_SKC_Pro.DTSX45Pistol'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTSX45PistolHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTSX45Pistol'
	PenetrateForce=135
	bPenetrate=True
	FlashScaleFactor=0.9
	Chaos=0.250000
	BotRefireRate=0.750000
}
