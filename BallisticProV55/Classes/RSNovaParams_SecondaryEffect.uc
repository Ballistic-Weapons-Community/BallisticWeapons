//=============================================================================
// RSNovaParams_SecondaryEffect.
//
// The values most RSNova SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RSNovaParams_SecondaryEffect extends MeleeEffectParams;

defaultproperties
{
	TraceRange=(Min=200.000000,Max=200.000000)
	WaterTraceRange=5000.0
	DamageType=Class'BallisticProV55.DT_RSNovaStab'
	DamageTypeHead=Class'BallisticProV55.DT_RSNovaStabHead'
	DamageTypeArm=Class'BallisticProV55.DT_RSNovaStab'
	ChargeDamageBonusFactor=1
	PenetrationEnergy=0.000000
	HookStopFactor=1.700000
	HookPullForce=150.000000
	SpreadMode=FSM_Rectangle
	Recoil=0.0
	Chaos=-1.0
	BotRefireRate=0.800000
	WarnTargetPct=0.050000
}
