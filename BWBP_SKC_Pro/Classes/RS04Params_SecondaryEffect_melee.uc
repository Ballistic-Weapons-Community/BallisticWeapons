//=============================================================================
// RS04Params_SecondaryEffect_melee.
//
// The values most RS04 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RS04Params_SecondaryEffect_melee extends MeleeEffectParams;

defaultproperties
{
	TraceRange=(Min=96.000000,Max=96.000000)
	WaterTraceRange=5000.0
	Damage=35.0
	HeadMult=2.5
	LimbMult=0.6
	DamageType=Class'BWBP_SKC_Pro.DTRS04Stab'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTRS04Stab'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTRS04Stab'
	ChargeDamageBonusFactor=1
	PenetrationEnergy=0.000000
	HookStopFactor=1.700000
	HookPullForce=100.000000
	SpreadMode=FSM_Rectangle
	FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.X4.X4_Melee',Radius=32.000000,batten=false)
	Recoil=0.0
	Chaos=-1.0
	BotRefireRate=0.800000
	WarnTargetPct=0.100000
}
