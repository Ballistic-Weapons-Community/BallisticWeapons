//=============================================================================
// KF8XParams_PrimaryEffect.
//
// The values most KF8X PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class KF8XParams_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_OP_Pro.KF8XToxicBolt'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	LimbMult=0.85
	Recoil=0.0
	Chaos=0.15
	BotRefireRate=0.500000
	WarnTargetPct=0.150000
}
