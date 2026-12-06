//=============================================================================
// MD24Params_PrimaryEffect.
//
// The values most MD24 PrimaryEffect blocks share (16 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MD24Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	PenetrationEnergy=16
	RangeAtten=0.5
	DamageType=Class'BallisticProV55.DTMD24Pistol'
	DamageTypeHead=Class'BallisticProV55.DTMD24PistolHead'
	DamageTypeArm=Class'BallisticProV55.DTMD24Pistol'
	PenetrateForce=150
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter'
	FlashScaleFactor=0.750000
	BotRefireRate=0.900000
}
