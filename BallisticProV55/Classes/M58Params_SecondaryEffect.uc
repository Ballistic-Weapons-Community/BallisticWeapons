//=============================================================================
// M58Params_SecondaryEffect.
//
// The values most M58 SecondaryEffect blocks share (3 blocks in Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M58Params_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	FireSound=(Sound=Sound'BW_Core_WeaponSound.NRP57.NRP57-Throw',Volume=0.5,Radius=12.000000,batten=false)
	ProjectileClass=Class'BallisticProV55.M58Rolled'
	SpawnOffset=(Z=-14.000000)
	Speed=350.000000
	MaxSpeed=350.000000
	Damage=0
	DamageRadius=200.000000
	HeadMult=1.0
	LimbMult=1.0
	WarnTargetPct=0.500000
}
