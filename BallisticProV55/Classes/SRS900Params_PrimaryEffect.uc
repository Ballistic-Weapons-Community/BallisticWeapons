//=============================================================================
// SRS900Params_PrimaryEffect.
//
// The values most SRS900 PrimaryEffect blocks share (10 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SRS900Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=30000.000000,Max=30000.000000)
	PenetrationEnergy=48
	LimbMult=0.75
	DamageType=Class'BallisticProV55.DTSRS900Rifle'
	DamageTypeHead=Class'BallisticProV55.DTSRS900RifleHead'
	DamageTypeArm=Class'BallisticProV55.DTSRS900Rifle'
	PenetrateForce=180
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter'
	FlashScaleFactor=0.500000
	WarnTargetPct=0.200000
}
