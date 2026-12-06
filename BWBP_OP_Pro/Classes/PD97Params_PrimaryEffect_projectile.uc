//=============================================================================
// PD97Params_PrimaryEffect_projectile.
//
// The values most PD97 PrimaryEffect blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class PD97Params_PrimaryEffect_projectile extends ProjectileEffectParams;

defaultproperties
{
	SpawnOffset=(X=15.000000,Y=15.000000,Z=-20.000000)
	Chaos=0.150000
	BotRefireRate=0.700000
	WarnTargetPct=0.300000
}
