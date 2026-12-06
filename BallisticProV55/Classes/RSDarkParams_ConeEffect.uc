//=============================================================================
// RSDarkParams_ConeEffect.
//
// The values most RSDark ConeEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RSDarkParams_ConeEffect extends ProjectileEffectParams;

defaultproperties
{
	SpawnOffset=(X=0,Y=0,Z=0)
	Speed=
	AccelSpeed=
	MaxSpeed=
	Damage=50.000000
	DamageRadius=
	MomentumTransfer=
	MaxDamageGainFactor=
	DamageGainStartTime=
	DamageGainEndTime=
	Recoil=7.000000
	Chaos=0.000000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.DarkStar.Dark-AltFireStart',Slot=SLOT_Interact,bNoOverride=False)
	WarnTargetPct=0.200000
}
