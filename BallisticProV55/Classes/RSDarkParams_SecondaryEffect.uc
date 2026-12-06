//=============================================================================
// RSDarkParams_SecondaryEffect.
//
// The values most RSDark SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RSDarkParams_SecondaryEffect extends MeleeEffectParams;

defaultproperties
{
	TraceRange=(Min=180.000000,Max=180.000000)
	WaterTraceRange=5000.0
	Damage=50.0
	HeadMult=1.0f
	LimbMult=1.0
	DamageType=Class'BallisticProV55.DT_RSDarkStab'
	DamageTypeHead=Class'BallisticProV55.DT_RSDarkStabHead'
	DamageTypeArm=Class'BallisticProV55.DT_RSDarkStab'
	ChargeDamageBonusFactor=1
	PenetrationEnergy=0.000000
	HookStopFactor=1.000000
	HookPullForce=100.000000
	SpreadMode=FSM_Rectangle
	FireSound=(Sound=Sound'BW_Core_WeaponSound.DarkStar.Dark-SawOpen',Radius=32.000000,batten=false)
	Recoil=0.0
	Chaos=-1.0
	BotRefireRate=0.800000
	WarnTargetPct=0.050000
}
