//=============================================================================
// M2020Params_OfflineEffect.
//
// The values most M2020 OfflineEffect blocks share (4 blocks in Comp, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M2020Params_OfflineEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=30000.000000,Max=30000.000000)
	Damage=40
	LimbMult=0.75
	DamageType=Class'BWBP_SKC_Pro.DT_M2020Off'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_M2020HeadOff'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_M2020Off'
	PenetrateForce=600
	PenetrationEnergy=48
	bPenetrate=True
	PDamageFactor=0.750000
	WallPDamageFactor=0.750000
	FlashScaleFactor=1.000000
	BotRefireRate=0.500000
	WarnTargetPct=0.400000
}
