//=============================================================================
// ScarabParams_PrimaryEffect.
//
// The values most Scarab PrimaryEffect blocks share (3 blocks in Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class ScarabParams_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_APC_Pro.ScarabThrown'
	SpawnOffset=(X=25.000000,Y=10.000000,Z=2.000000)
	Speed=1400.000000
	MaxSpeed=1500.000000
	Damage=50
	DamageRadius=512.000000
	HeadMult=1.0
	LimbMult=1.0
	BotRefireRate=0.4
	WarnTargetPct=0.75
	FireSound=(Sound=Sound'BWBP_APC_Sounds.CruGren.CruGren-Throw',Radius=32.000000,batten=false)
}
