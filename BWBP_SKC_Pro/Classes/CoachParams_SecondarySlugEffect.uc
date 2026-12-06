//=============================================================================
// CoachParams_SecondarySlugEffect.
//
// The values most Coach SecondarySlugEffect blocks share (4 blocks in Classic, Comp, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class CoachParams_SecondarySlugEffect extends ShotgunEffectParams;

defaultproperties
{
	TraceCount=1
	TracerClass=Class'BWBP_SKC_Pro.TraceEmitter_X83AM'
	ImpactManager=Class'BWBP_SKC_Pro.IM_ExpBullet'
	DamageType=Class'BWBP_SKC_Pro.DT_CoachSlug'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_CoachSlug'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_CoachSlug'
	PenetrateForce=500
	bPenetrate=True
	FlashScaleFactor=3.000000
	Chaos=1.000000
	BotRefireRate=0.60000
	WarnTargetPct=0.500000
}
