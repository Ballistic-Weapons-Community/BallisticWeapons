//=============================================================================
// Fifty9Params_PrimaryEffect.
//
// The values most Fifty9 PrimaryEffect blocks share (4 blocks in Classic, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class Fifty9Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	DamageType=Class'BallisticProV55.DTFifty9SMG'
	DamageTypeHead=Class'BallisticProV55.DTFifty9SMGHead'
	DamageTypeArm=Class'BallisticProV55.DTFifty9SMG'
	bPenetrate=True
	PDamageFactor=0.6
	WallPDamageFactor=0.4
	SpreadMode=FSM_Rectangle
	FlashScaleFactor=0.600000
	Chaos=-1.0
}
