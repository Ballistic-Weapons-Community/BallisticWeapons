//=============================================================================
// RS8Params_PrimaryEffect.
//
// The values most RS8 PrimaryEffect blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RS8Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	RangeAtten=0.5
	DamageType=Class'BallisticProV55.DTRS8Pistol'
	DamageTypeHead=Class'BallisticProV55.DTRS8PistolHead'
	DamageTypeArm=Class'BallisticProV55.DTRS8Pistol'
	PenetrateForce=135
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter'
	BotRefireRate=0.750000
}
