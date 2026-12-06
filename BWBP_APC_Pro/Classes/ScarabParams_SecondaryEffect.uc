//=============================================================================
// ScarabParams_SecondaryEffect.
//
// The values most Scarab SecondaryEffect blocks share (3 blocks in Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class ScarabParams_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_APC_Pro.ScarabRolled'
	SpawnOffset=(Z=-14.000000)
	Speed=1000.000000
	MaxSpeed=1500.000000
	Damage=50.000000
	DamageRadius=512.000000
	HeadMult=1.0
	LimbMult=1.0
	WarnTargetPct=0.500000
	FireSound=(Sound=Sound'BWBP_APC_Sounds.CruGren.CruGren-Throw',Radius=32.000000,batten=false)
}
