//=============================================================================
// A51GrenadeParams_SecondaryEffect.
//
// The values most A51Grenade SecondaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class A51GrenadeParams_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SWC_Pro.A51Rolled'
	SpawnOffset=(Z=-14.000000)
	Speed=1000.000000
	MaxSpeed=1500.000000
	Damage=100.000000
	DamageRadius=250.000000
	HeadMult=1.0
	LimbMult=1.0
	WarnTargetPct=0.500000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.NRP57.NRP57-Throw',Radius=32.000000,batten=false)
}
