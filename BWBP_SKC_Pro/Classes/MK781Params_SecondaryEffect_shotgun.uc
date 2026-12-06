//=============================================================================
// MK781Params_SecondaryEffect_shotgun.
//
// The values most MK781 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MK781Params_SecondaryEffect_shotgun extends ShotgunEffectParams;

defaultproperties
{
	TraceRange=(Min=2000.000000,Max=4000.000000)
	WaterTraceRange=5000.0
	RangeAtten=1.000000
	TracerClass=Class'BWBP_SKC_Pro.TraceEmitter_Supercharge'
	ImpactManager=Class'BWBP_SKC_Pro.IM_Supercharge'
	DamageType=Class'BWBP_SKC_Pro.DT_Mk781Electro'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_Mk781Electro'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_Mk781Electro'
	PenetrateForce=100
	bPenetrate=True
	MuzzleFlashClass=Class'BWBP_SKC_Pro.PlasmaFlashEmitter'
	FlashScaleFactor=2.000000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.HyperBeamCannon.343Primary-Hit',Volume=1.600000)
	Recoil=768.000000
	HipSpreadFactor=1.000000
	BotRefireRate=0.900000
}
