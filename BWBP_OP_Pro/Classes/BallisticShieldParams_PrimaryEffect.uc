//=============================================================================
// BallisticShieldParams_PrimaryEffect.
//
// The values most BallisticShield PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class BallisticShieldParams_PrimaryEffect extends MeleeEffectParams;

defaultproperties
{
	TraceRange=(Min=140.000000,Max=140.000000)
	Damage=65
	Fatigue=0.150000
	DamageType=Class'BWBP_OP_Pro.DTBallisticShield'
	DamageTypeHead=Class'BWBP_OP_Pro.DTBallisticShield'
	DamageTypeArm=Class'BWBP_OP_Pro.DTBallisticShield'
	HookStopFactor=1.700000
	BotRefireRate=0.99
	WarnTargetPct=0.3
	FireSound=(Sound=Sound'BW_Core_WeaponSound.M763.M763Swing',Volume=0.5,Radius=12.000000,batten=false)
}
