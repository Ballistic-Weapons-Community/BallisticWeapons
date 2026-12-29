//=============================================================================
// T10Params_PrimaryEffect.
//
// The values most T10 PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class T10Params_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BallisticProV55.T10Thrown'
	SpawnOffset=(X=25.000000,Y=10.000000,Z=2.000000)
	Damage=20
	DamageRadius=200.000000
	Speed=1000.000000
	HeadMult=1.0
	LimbMult=1.0
}
