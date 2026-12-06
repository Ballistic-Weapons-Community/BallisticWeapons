//=============================================================================
// RSNovaParams_LightningEffect.
//
// The values most RSNova LightningEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RSNovaParams_LightningEffect extends ProjectileEffectParams;

defaultproperties
{
	MuzzleFlashClass=Class'BallisticProV55.RSNovaSlowMuzzleFlash'
	SpawnOffset=(X=0,Y=0,Z=0)
	Speed=
	AccelSpeed=
	MaxSpeed=
	DamageRadius=
	MomentumTransfer=
	MaxDamageGainFactor=
	DamageGainStartTime=
	DamageGainEndTime=
	Recoil=7.000000
	Chaos=0.060000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.NovaStaff.Nova-AltFireStart',Slot=SLOT_Interact,bNoOverride=False)
	WarnTargetPct=0.200000
}
