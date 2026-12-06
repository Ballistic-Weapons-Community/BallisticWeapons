//=============================================================================
// A51GrenadeParams_PrimaryEffect.
//
// The values most A51Grenade PrimaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class A51GrenadeParams_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SWC_Pro.A51Thrown'
	SpawnOffset=(X=25.000000,Y=10.000000,Z=2.000000)
	Damage=100
	DamageRadius=250.000000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.NRP57.NRP57-Throw',Radius=32.000000,batten=false)
	Speed=1400.000000
	MaxSpeed=1500.000000
	HeadMult=1.0
	LimbMult=1.0
	BotRefireRate=0.4
	WarnTargetPct=0.75
}
