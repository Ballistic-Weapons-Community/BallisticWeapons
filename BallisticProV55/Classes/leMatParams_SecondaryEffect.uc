//=============================================================================
// leMatParams_SecondaryEffect.
//
// The values most leMat SecondaryEffect blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class leMatParams_SecondaryEffect extends ShotgunEffectParams;

defaultproperties
{
	TraceCount=1
	TracerClass=Class'BallisticProV55.TraceEmitter_Shotgun'
	ImpactManager=Class'BallisticProV55.IM_Shell'
	DamageType=Class'BallisticProV55.DTleMatShotgun'
	DamageTypeHead=Class'BallisticProV55.DTleMatShotgunHead'
	DamageTypeArm=Class'BallisticProV55.DTleMatShotgun'
	PenetrateForce=100
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.MRT6FlashEmitter'
	FlashScaleFactor=2.000000
	Chaos=0.300000
	BotRefireRate=0.7
	WarnTargetPct=0.5
}
