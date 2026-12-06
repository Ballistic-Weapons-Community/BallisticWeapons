//=============================================================================
// A73Params_ProjEffect.
//
// The values most A73 ProjEffect blocks share (6 blocks in Comp, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class A73Params_ProjEffect extends ProjectileEffectParams;

defaultproperties
{
	SpawnOffset=(X=30.000000,Y=5.000000,Z=-8.000000)
	MaxSpeed=14000.000000
	MaxDamageGainFactor=0.75
	DamageGainStartTime=0.05
	DamageGainEndTime=0.25
	Chaos=0.020000
	WarnTargetPct=0.200000
	BotRefireRate=0.500000
}
