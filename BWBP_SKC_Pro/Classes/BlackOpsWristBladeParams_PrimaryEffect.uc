//=============================================================================
// BlackOpsWristBladeParams_PrimaryEffect.
//
// The values most BlackOpsWristBlade PrimaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class BlackOpsWristBladeParams_PrimaryEffect extends MeleeEffectParams;

defaultproperties
{
	TraceRange=(Min=100.000000,Max=100.000000)
	DamageType=Class'BWBP_SKC_Pro.DTBOBTorso'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTBOBHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTBOBLimb'
	FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.UZI.Melee',Volume=2.100000,Radius=32.000000,batten=false)
	BotRefireRate=0.800000
	WarnTargetPct=0.100000
}
