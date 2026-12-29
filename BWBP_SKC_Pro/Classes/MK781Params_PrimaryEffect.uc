//=============================================================================
// MK781Params_PrimaryEffect.
//
// The values most MK781 PrimaryEffect blocks share (11 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MK781Params_PrimaryEffect extends ShotgunEffectParams;

defaultproperties
{
	WaterTraceRange=5000.0
	TraceCount=1
	TracerClass=Class'BallisticProV55.TraceEmitter_AP'
	ImpactManager=Class'BallisticProV55.IM_BigBullet'
	DamageType=Class'BWBP_SKC_Pro.DTM781Shotgun'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTM781ShotgunHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTM781Shotgun'
	MuzzleFlashClass=Class'BWBP_SKC_Pro.Mk781FlashEmitter'
	FlashScaleFactor=1.000000
	BotRefireRate=0.900000
	WarnTargetPct=0.100000
}
