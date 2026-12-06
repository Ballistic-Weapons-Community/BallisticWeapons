//=============================================================================
// FP7Params_SecondaryEffect.
//
// The values most FP7 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FP7Params_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BallisticProV55.FP7Rolled'
	SpawnOffset=(Z=-14.000000)
	DamageRadius=200.000000
	HeadMult=1.0
	LimbMult=1.0
	SpreadMode=FSM_Rectangle
	Recoil=0.0
	Chaos=-1.0
	WarnTargetPct=0.500000
}
