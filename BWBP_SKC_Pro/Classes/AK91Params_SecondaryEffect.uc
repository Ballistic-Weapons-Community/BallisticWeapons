//=============================================================================
// AK91Params_SecondaryEffect.
//
// The values most AK91 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AK91Params_SecondaryEffect extends ShotgunEffectParams;

defaultproperties
{
	TraceRange=(Min=600.000000,Max=600.000000)
	RangeAtten=0.2
	TraceCount=3
	TracerClass=Class'BWBP_SKC_Pro.TraceEmitter_Supercharge'
	ImpactManager=Class'BWBP_SKC_Pro.IM_GRSXXLaser'
	Damage=5
	DamageType=Class'BWBP_SKC_Pro.DT_AK91ZappedAlt'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_AK91ZappedAlt'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_AK91ZappedAlt'
	MuzzleFlashClass=Class'A49FlashEmitter'
	FireSound=(Sound=Sound'BW_Core_WeaponSound.LightningGun.LG-SecFire',Volume=1.000000)
	Chaos=0.500000
	BotRefireRate=0.900000
	WarnTargetPct=0.100000
}
