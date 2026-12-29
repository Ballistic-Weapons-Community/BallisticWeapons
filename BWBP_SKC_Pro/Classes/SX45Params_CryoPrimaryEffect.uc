//=============================================================================
// SX45Params_CryoPrimaryEffect.
//
// The values most SX45 CryoPrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SX45Params_CryoPrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=4000.000000,Max=4000.000000)
	DamageType=Class'BWBP_SKC_Pro.DTSX45Pistol_Cryo'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTSX45PistolHead_Cryo'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTSX45Pistol_Cryo'
	PenetrateForce=135
	bPenetrate=True
	MuzzleFlashClass=Class'BWBP_SKC_Pro.SX45CryoFlash'
	Chaos=0.250000
	BotRefireRate=0.750000
}
