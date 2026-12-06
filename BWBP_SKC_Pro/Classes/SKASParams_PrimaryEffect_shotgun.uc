//=============================================================================
// SKASParams_PrimaryEffect_shotgun.
//
// The values most SKAS PrimaryEffect blocks share (3 blocks in Classic, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SKASParams_PrimaryEffect_shotgun extends ShotgunEffectParams;

defaultproperties
{
	TraceRange=(Min=2000.000000,Max=4000.000000)
	WaterTraceRange=5000.0
	RangeAtten=0.300000
	TraceCount=10
	TracerClass=Class'BallisticProV55.TraceEmitter_Shotgun'
	ImpactManager=Class'BallisticProV55.IM_Shell'
	LimbMult=0.35
	DamageType=Class'BWBP_SKC_Pro.DTSKASShotgun'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTSKASShotgunHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTSKASShotgun'
	PenetrationEnergy=16.000000
	PenetrateForce=100
	PDamageFactor=0.6
	WallPDamageFactor=0.4
	MuzzleFlashClass=Class'BallisticProV55.MRT6FlashEmitter_C'
	FlashScaleFactor=1.000000
	Chaos=-1.0
	Inaccuracy=(X=900,Y=900)
	HipSpreadFactor=1.000000
	BotRefireRate=0.900000
	WarnTargetPct=0.100000
}
