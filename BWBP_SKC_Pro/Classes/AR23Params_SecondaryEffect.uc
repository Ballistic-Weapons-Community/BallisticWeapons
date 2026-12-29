//=============================================================================
// AR23Params_SecondaryEffect.
//
// The values most AR23 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AR23Params_SecondaryEffect extends ShotgunEffectParams;

defaultproperties
{
	WaterTraceRange=5000.0
	ImpactManager=Class'BallisticProV55.IM_Shell'
	DamageType=Class'BWBP_SKC_Pro.DT_AR23Flak'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_AR23Flak'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_AR23Flak'
	bPenetrate=True
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
	FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.Misc.FLAK-Fire',Volume=1.800000)
}
