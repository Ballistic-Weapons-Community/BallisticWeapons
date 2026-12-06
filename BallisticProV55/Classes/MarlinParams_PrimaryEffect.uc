//=============================================================================
// MarlinParams_PrimaryEffect.
//
// The values most Marlin PrimaryEffect blocks share (13 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MarlinParams_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	PenetrationEnergy=48
	DamageType=Class'BallisticProV55.DTMarlinRifle'
	DamageTypeHead=Class'BallisticProV55.DTMarlinRifleHead'
	DamageTypeArm=Class'BallisticProV55.DTMarlinRifle'
	PenetrateForce=150
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.R78FlashEmitter'
	Chaos=-1.0
	BotRefireRate=0.300000
	WarnTargetPct=0.050000
}
