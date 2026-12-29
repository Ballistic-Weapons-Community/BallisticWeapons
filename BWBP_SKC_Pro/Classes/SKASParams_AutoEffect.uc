//=============================================================================
// SKASParams_AutoEffect.
//
// The values most SKAS AutoEffect blocks share (4 blocks in Comp, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SKASParams_AutoEffect extends ShotgunEffectParams;

defaultproperties
{
	TraceRange=(Min=2560.000000,Max=2560.000000)
	RangeAtten=0.250000
	TracerClass=Class'BallisticProV55.TraceEmitter_Shotgun'
	ImpactManager=Class'BallisticProV55.IM_Shell'
	PushbackForce=180.000000
	DamageType=Class'BWBP_SKC_Pro.DTSKASShotgun'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTSKASShotgunHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTSKASShotgun'
	PenetrateForce=100
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.MRT6FlashEmitter'
	Chaos=0.300000
	BotRefireRate=0.800000
	WarnTargetPct=0.400000
	Inaccuracy=(X=310,Y=310)
}
