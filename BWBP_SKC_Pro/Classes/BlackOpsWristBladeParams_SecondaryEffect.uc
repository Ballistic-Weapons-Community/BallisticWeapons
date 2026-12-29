//=============================================================================
// BlackOpsWristBladeParams_SecondaryEffect.
//
// The values most BlackOpsWristBlade SecondaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class BlackOpsWristBladeParams_SecondaryEffect extends MeleeEffectParams;

defaultproperties
{
	DamageType=Class'BWBP_SKC_Pro.DTBOBTorsoLunge'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTBOBHeadLunge'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTBOBTorsoLunge'
	HookStopFactor=1.700000
	HookPullForce=100.000000
	FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.UZI.Melee',Volume=2.500000,Radius=32.000000,batten=false)
	BotRefireRate=0.800000
	WarnTargetPct=0.050000
}
