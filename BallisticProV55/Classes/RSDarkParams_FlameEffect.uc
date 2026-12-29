//=============================================================================
// RSDarkParams_FlameEffect.
//
// The values most RSDark FlameEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RSDarkParams_FlameEffect extends ProjectileEffectParams;

defaultproperties
{
	SpawnOffset=(X=40.000000,Y=8.000000,Z=-10.000000)
	AccelSpeed=0.000000
	Damage=12.000000
	DamageRadius=192.000000
	MomentumTransfer=0.000000
	Recoil=7.000000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.DarkStar.Dark-AltFireStart',Slot=SLOT_Interact,bNoOverride=False)
	ProjectileClass=Class'BallisticProV55.RSDarkFlameProjectile'
	WarnTargetPct=0.200000
}
