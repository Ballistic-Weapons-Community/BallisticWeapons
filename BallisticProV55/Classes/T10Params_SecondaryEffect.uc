//=============================================================================
// T10Params_SecondaryEffect.
//
// The values most T10 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class T10Params_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BallisticProV55.T10Rolled'
	SpawnOffset=(Z=-14.000000)
	Damage=20.000000
	DamageRadius=200.000000
	HeadMult=1.0
	LimbMult=1.0
	SpreadMode=FSM_Rectangle
	WarnTargetPct=0.500000
}
