//=============================================================================
// A42Params_ProjEffect.
//
// The values most A42 ProjEffect blocks share (4 blocks in Comp, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class A42Params_ProjEffect extends ProjectileEffectParams;

defaultproperties
{
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-7.000000)
	Speed=3000.000000
	DamageRadius=48.000000
	AccelSpeed=60000.000000
	MaxDamageGainFactor=0.35
	DamageGainStartTime=0.05
	DamageGainEndTime=0.25
	Chaos=0.130000
	Inaccuracy=(X=32,Y=32)
	WarnTargetPct=0.200000
}
