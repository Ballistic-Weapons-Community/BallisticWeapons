//=============================================================================
// RS04Params_PrimaryEffect.
//
// The values most RS04 PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RS04Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	DamageType=Class'BWBP_SKC_Pro.DTRS04Pistol'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTRS04PistolHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTRS04Pistol'
	PenetrateForce=150
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter'
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.M1911.M1911-Fire',Volume=1.200000)
	BotRefireRate=0.300000
	WarnTargetPct=0.100000
}
