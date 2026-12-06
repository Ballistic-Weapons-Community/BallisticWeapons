//=============================================================================
// SX45Params_PrimaryEffect.
//
// The values most SX45 PrimaryEffect blocks share (4 blocks in Classic, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SX45Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	DamageType=Class'BWBP_SKC_Pro.DTSX45Pistol'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTSX45PistolHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTSX45Pistol'
	bPenetrate=True
	PDamageFactor=0.6
	WallPDamageFactor=0.4
	SpreadMode=FSM_Rectangle
	BotRefireRate=0.300000
	WarnTargetPct=0.100000
}
