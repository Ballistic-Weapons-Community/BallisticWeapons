//=============================================================================
// CoachParams_PrimaryEffect_shotgun.
//
// The values most Coach PrimaryEffect blocks share (23 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class CoachParams_PrimaryEffect_shotgun extends ShotgunEffectParams;

defaultproperties
{
	MuzzleFlashClass=Class'BallisticProV55.MRT6FlashEmitter'
	FlashScaleFactor=1.500000
	Chaos=1.000000
	BotRefireRate=0.60000
	WarnTargetPct=0.500000
}
