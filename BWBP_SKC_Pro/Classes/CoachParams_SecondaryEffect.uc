//=============================================================================
// CoachParams_SecondaryEffect.
//
// The values most Coach SecondaryEffect blocks share (5 blocks in Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class CoachParams_SecondaryEffect extends ShotgunEffectParams;

defaultproperties
{
	TraceCount=10
	DamageType=Class'BWBP_SKC_Pro.DT_CoachShot'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_CoachShot'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_CoachShot'
	MuzzleFlashClass=Class'BallisticProV55.MRT6FlashEmitter'
	TracerClass=Class'BallisticProV55.TraceEmitter_MRTsix'
	ImpactManager=Class'BallisticProV55.IM_Shell'
	FlashScaleFactor=1.500000
	Chaos=1.000000
	BotRefireRate=0.60000
	WarnTargetPct=0.500000
}
