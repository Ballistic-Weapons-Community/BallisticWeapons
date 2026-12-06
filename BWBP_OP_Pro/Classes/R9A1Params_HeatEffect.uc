//=============================================================================
// R9A1Params_HeatEffect.
//
// The values most R9A1 HeatEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class R9A1Params_HeatEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=30000.000000,Max=30000.000000)
	WaterTraceRange=5000
	DamageType=Class'BWBP_OP_Pro.DTR9A1Rifle_Laser'
	DamageTypeHead=Class'BWBP_OP_Pro.DTR9A1RifleHead_Laser'
	DamageTypeArm=Class'BWBP_OP_Pro.DTR9A1Rifle_Laser'
	PenetrateForce=150
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.R9FlashEmitter'
	FlashScaleFactor=1.400000
	Chaos=0.450000
	BotRefireRate=0.6
	WarnTargetPct=0.35
	FireSound=(Sound=Sound'BW_Core_WeaponSound.USSR.USSR-Fire',Volume=0.800000)
}
