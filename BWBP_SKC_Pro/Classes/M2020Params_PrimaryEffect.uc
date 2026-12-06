//=============================================================================
// M2020Params_PrimaryEffect.
//
// The values most M2020 PrimaryEffect blocks share (4 blocks in Classic, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M2020Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=15000.000000,Max=20000.000000)
	WaterTraceRange=18000.0
	DecayRange=(Min=0.0,Max=0.0)
	RangeAtten=0.900000
	DamageType=Class'BWBP_SKC_Pro.DT_M2020Pwr'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_M2020HeadPwr'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_M2020LimbPwr'
	PenetrateForce=600
	bPenetrate=True
	PDamageFactor=0.750000
	WallPDamageFactor=0.750000
	MuzzleFlashClass=Class'BWBP_SKC_Pro.M2020FlashEmitter'
	FlashScaleFactor=1.200000
	Chaos=-1.0
	Inaccuracy=(X=1,Y=1)
	BotRefireRate=0.900000
	WarnTargetPct=0.100000
}
