//=============================================================================
// RaygunParams_PrimaryEffect.
//
// The values most Raygun PrimaryEffect blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RaygunParams_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	MaxSpeed=10000.000000
	AccelSpeed=80000.000000
	MuzzleFlashClass=Class'BWBP_OP_Pro.RaygunMuzzleFlashAlt'
	FlashScaleFactor=2.500000
	Chaos=0.070000
	BotRefireRate=0.70000
	WarnTargetPct=0.200000
}
