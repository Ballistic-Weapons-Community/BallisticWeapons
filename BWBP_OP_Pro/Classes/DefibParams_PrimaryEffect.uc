//=============================================================================
// DefibParams_PrimaryEffect.
//
// The values most Defib PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class DefibParams_PrimaryEffect extends MeleeEffectParams;

defaultproperties
{
	Damage=40
	Fatigue=0.015000
	DamageType=Class'BWBP_OP_Pro.DTShockGauntlet'
	DamageTypeHead=Class'BWBP_OP_Pro.DTShockGauntlet'
	DamageTypeArm=Class'BWBP_OP_Pro.DTShockGauntlet'
	BotRefireRate=0.800000
	WarnTargetPct=0.050000
	FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.MRS38.RSS-ElectroSwing',Radius=32.000000,batten=false)
}
