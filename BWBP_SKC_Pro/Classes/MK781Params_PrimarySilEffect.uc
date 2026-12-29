//=============================================================================
// MK781Params_PrimarySilEffect.
//
// The values most MK781 PrimarySilEffect blocks share (3 blocks in Classic, Comp, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MK781Params_PrimarySilEffect extends ShotgunEffectParams;

defaultproperties
{
	TraceRange=(Min=3000.000000,Max=5000.000000)
	WaterTraceRange=5000.0
	RangeAtten=0.45
	TraceCount=10
	TracerClass=Class'BWBP_SKC_Pro.TraceEmitter_Flechette'
	ImpactManager=Class'BallisticProV55.IM_Shell'
	DamageType=Class'BWBP_SKC_Pro.DTM781Shotgun'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTM781ShotgunHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTM781Shotgun'
	PenetrationEnergy=16.000000
	MuzzleFlashClass=Class'BallisticProV55.XK2SilencedFlash'
	FlashScaleFactor=1.000000
	Recoil=512.000000
	Inaccuracy=(X=128,Y=128)
	BotRefireRate=0.800000
	WarnTargetPct=0.400000
}
