//=============================================================================
// RSNovaParams_GodStrikeEffect.
//
// The values most RSNova GodStrikeEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RSNovaParams_GodStrikeEffect extends ProjectileEffectParams;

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
	Chaos=0.060000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.NovaStaff.Nova-LightningBolt',Slot=SLOT_Interact,bNoOverride=False)
	WarnTargetPct=0.200000
}
