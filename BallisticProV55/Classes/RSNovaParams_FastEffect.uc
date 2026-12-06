//=============================================================================
// RSNovaParams_FastEffect.
//
// The values most RSNova FastEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RSNovaParams_FastEffect extends ProjectileEffectParams;

defaultproperties
{
	MuzzleFlashClass=Class'BallisticProV55.RSNovaFastMuzzleFlash'
	SpawnOffset=(X=12.000000,Y=8.000000,Z=-9.000000)
	Speed=5500
	MaxSpeed=14000
	DamageRadius=48.000000
	MomentumTransfer=10000.000000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.NovaStaff.Nova-Fire2',Slot=SLOT_Interact,bNoOverride=False)
	ProjectileClass=Class'BallisticProV55.RSNovaFastProjectile'
	WarnTargetPct=0.200000
}
