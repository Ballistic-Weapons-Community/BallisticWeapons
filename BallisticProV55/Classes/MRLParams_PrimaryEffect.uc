//=============================================================================
// MRLParams_PrimaryEffect.
//
// The values most MRL PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MRLParams_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BallisticProV55.MRLRocket'
	SpawnOffset=(X=28.000000,Y=10.000000,Z=-8.000000)
	MomentumTransfer=20000.000000
	SpreadMode=FSM_Rectangle
	MuzzleFlashClass=Class'BallisticProV55.MRLFlashEmitter'
	FireSound=(Sound=Sound'BW_Core_WeaponSound.MRL.MRL-Fire',Volume=1.200000,bNoOverride=False)
	WarnTargetPct=0.200000
}
