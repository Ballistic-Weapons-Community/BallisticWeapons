//=============================================================================
// M58Params_PrimaryEffect.
//
// The values most M58 PrimaryEffect blocks share (3 blocks in Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M58Params_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BallisticProV55.M58Thrown'
	SpawnOffset=(X=25.000000,Y=10.000000,Z=2.000000)
	Damage=0
	DamageRadius=200.000000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.NRP57.NRP57-Throw',Volume=0.5,Radius=12.000000,batten=false)
	Speed=1000.000000
	MaxSpeed=1500.000000
	HeadMult=1.0f
	LimbMult=1.0
	Recoil=0.0
	Chaos=-1.0
	WarnTargetPct=0.500000
}
