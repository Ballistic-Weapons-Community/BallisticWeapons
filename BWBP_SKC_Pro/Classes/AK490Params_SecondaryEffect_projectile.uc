//=============================================================================
// AK490Params_SecondaryEffect_projectile.
//
// The values most AK490 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AK490Params_SecondaryEffect_projectile extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SKC_Pro.AK490Knife'
	SpawnOffset=(X=12.000000,Y=10.000000,Z=-15.000000)
	Speed=8500.000000
	MaxSpeed=8500.000000
	Damage=90
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
}
