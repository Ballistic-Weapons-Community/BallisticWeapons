//=============================================================================
// MAG78Params_PrimaryEffect.
//
// The values most MAG78 PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MAG78Params_PrimaryEffect extends MeleeEffectParams;

defaultproperties
{
	TraceRange=(Min=175.000000,Max=175.000000)
	Fatigue=0.064000
	DamageType=Class'BWBP_OP_Pro.DT_MAGSAWStab'
	DamageTypeHead=Class'BWBP_OP_Pro.DT_MAGSAWStabHead'
	DamageTypeArm=Class'BWBP_OP_Pro.DT_MAGSAWStab'
	BotRefireRate=0.800000
	WarnTargetPct=0.100000
	FireSound=(Sound=Sound'BWBP_OP_Sounds.LongSword.SawSwing',Radius=378.000000,batten=false,bNoOverride=False)
}
