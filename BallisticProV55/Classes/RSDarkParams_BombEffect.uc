//=============================================================================
// RSDarkParams_BombEffect.
//
// The values most RSDark BombEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RSDarkParams_BombEffect extends ProjectileEffectParams;

defaultproperties
{
	SpawnOffset=(X=40.000000,Y=8.000000,Z=-10.000000)
	Speed=4000.000000
	AccelSpeed=0.000000
	MaxSpeed=4000.000000
	MomentumTransfer=80000.000000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.DarkStar.Dark-FireBall',Slot=SLOT_Interact,bNoOverride=False)
	ProjectileClass=Class'BallisticProV55.RSDarkFireBomb'
	WarnTargetPct=0.200000
}
