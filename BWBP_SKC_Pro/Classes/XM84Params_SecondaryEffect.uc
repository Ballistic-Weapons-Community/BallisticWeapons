//=============================================================================
// XM84Params_SecondaryEffect.
//
// The values most XM84 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class XM84Params_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SKC_Pro.XM84Rolled'
	SpawnOffset=(X=25.000000,Y=10.000000,Z=2.000000)
	Damage=45
	DamageRadius=768.000000
	HeadMult=1.00
	LimbMult=1.00
	BotRefireRate=0.4
	WarnTargetPct=0.75
}
