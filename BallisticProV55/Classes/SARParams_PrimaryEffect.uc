//=============================================================================
// SARParams_PrimaryEffect.
//
// The values most SAR PrimaryEffect blocks share (4 blocks in Classic, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SARParams_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	DecayRange=(Min=0.0,Max=0.0)
	DamageType=Class'BallisticProV55.DTSARRifle'
	DamageTypeHead=Class'BallisticProV55.DTSARRifleHead'
	DamageTypeArm=Class'BallisticProV55.DTSARRifle'
	bPenetrate=True
	PDamageFactor=0.6
	WallPDamageFactor=0.4
	SpreadMode=FSM_Rectangle
	WarnTargetPct=0.200000
}
