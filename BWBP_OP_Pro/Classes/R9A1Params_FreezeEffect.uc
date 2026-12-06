//=============================================================================
// R9A1Params_FreezeEffect.
//
// The values most R9A1 FreezeEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class R9A1Params_FreezeEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=30000.000000,Max=30000.000000)
	DamageType=Class'BWBP_OP_Pro.DTR9A1Rifle_Freeze'
	DamageTypeHead=Class'BWBP_OP_Pro.DTR9A1RifleHead_Freeze'
	DamageTypeArm=Class'BWBP_OP_Pro.DTR9A1Rifle_Freeze'
	PenetrateForce=150
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.R9FlashEmitter'
	FlashScaleFactor=1.400000
	Chaos=0.450000
	BotRefireRate=0.6
	WarnTargetPct=0.35
	FireSound=(Sound=Sound'BW_Core_WeaponSound.USSR.USSR-Fire',Volume=0.800000)
}
