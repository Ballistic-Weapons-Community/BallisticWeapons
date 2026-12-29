//=============================================================================
// DefibParams_SecondaryEffect.
//
// The values most Defib SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class DefibParams_SecondaryEffect extends MeleeEffectParams;

defaultproperties
{
	Damage=65
	Fatigue=0.030000
	DamageType=Class'BWBP_OP_Pro.DTShockGauntletAlt'
	DamageTypeHead=Class'BWBP_OP_Pro.DTShockGauntletAlt'
	DamageTypeArm=Class'BWBP_OP_Pro.DTShockGauntletAlt'
	BotRefireRate=0.800000
	WarnTargetPct=0.050000
	FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.MRS38.RSS-ElectroSwing',Radius=32.000000,batten=false)
}
