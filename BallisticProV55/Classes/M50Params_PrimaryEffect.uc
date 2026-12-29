//=============================================================================
// M50Params_PrimaryEffect.
//
// The values most M50 PrimaryEffect blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M50Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=12000.000000,Max=15000.000000)
	PenetrationEnergy=32
	DamageType=Class'BallisticProV55.DTM50Assault'
	DamageTypeHead=Class'BallisticProV55.DTM50AssaultHead'
	DamageTypeArm=Class'BallisticProV55.DTM50AssaultLimb'
	PenetrateForce=150
	bPenetrate=True
	FlashScaleFactor=1.25
	WarnTargetPct=0.200000
}
