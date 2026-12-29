//=============================================================================
// X3Params_PrimaryProjEffect.
//
// The values most X3 PrimaryProjEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class X3Params_PrimaryProjEffect extends ProjectileEffectParams;

defaultproperties
{
	Speed=3000
	HeadMult=2.5
	LimbMult=0.6
	SpreadMode=FSM_Rectangle
	Recoil=0.0
	Chaos=-1.0
	BotRefireRate=0.800000
	WarnTargetPct=0.100000
}
