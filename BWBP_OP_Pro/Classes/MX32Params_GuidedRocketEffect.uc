//=============================================================================
// MX32Params_GuidedRocketEffect.
//
// The values most MX32 GuidedRocketEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MX32Params_GuidedRocketEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_OP_Pro.MX32SeekerRocket'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
	FlashScaleFactor=0.500000
	Chaos=0.04
	Inaccuracy=(X=80,Y=40)
	BotRefireRate=0.600000
	WarnTargetPct=0.300000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.Misc.AIMS-Fire2',Volume=1.000000)
}
