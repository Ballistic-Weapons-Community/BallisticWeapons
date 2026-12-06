//=============================================================================
// SuperchargerParams_SecondaryEffect.
//
// The values most Supercharger SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SuperchargerParams_SecondaryEffect extends MeleeEffectParams;

defaultproperties
{
	TraceRange=(Min=160.000000,Max=160.000000)
	DamageType=Class'BWBP_SKC_Pro.DT_SuperchargeChomped'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_SuperchargeChomped'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_SuperchargeChomped'
	MuzzleFlashClass=Class'BWBP_SKC_Pro.PlasmaFlashEmitter'
	HookStopFactor=1.500000
	HookPullForce=150.000000
	WarnTargetPct=0.05
	FlashScaleFactor=0.500000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.Supercharger.SC-ChompStart',Volume=0.750000,Radius=256.000000)
}
