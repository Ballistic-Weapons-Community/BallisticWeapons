//=============================================================================
// MAG78Params_SecondaryEffect.
//
// The values most MAG78 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MAG78Params_SecondaryEffect extends MeleeEffectParams;

defaultproperties
{
	TraceRange=(Min=160.000000,Max=160.000000)
	DamageType=Class'DT_MAGSAWStab'
	DamageTypeHead=Class'DT_MAGSAWStabHead'
	DamageTypeArm=Class'DT_MAGSAWStab'
	HookStopFactor=1.500000
	HookPullForce=150.000000
	WarnTargetPct=0.05
	FireSound=(Sound=Sound'BW_Core_WeaponSound.DarkStar.Dark-SawOpen',Volume=0.750000,Radius=256.000000)
}
