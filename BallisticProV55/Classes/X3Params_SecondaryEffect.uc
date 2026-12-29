//=============================================================================
// X3Params_SecondaryEffect.
//
// The values most X3 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class X3Params_SecondaryEffect extends MeleeEffectParams;

defaultproperties
{
	DamageType=Class'BallisticProV55.DTX3Knife'
	DamageTypeHead=Class'BallisticProV55.DTX3KnifeHead'
	DamageTypeArm=Class'BallisticProV55.DTX3KnifeLimb'
	ChargeDamageBonusFactor=1
	PenetrationEnergy=0.000000
	HookStopFactor=1.700000
	SpreadMode=FSM_Rectangle
	Recoil=0.0
	Chaos=-1.0
}
