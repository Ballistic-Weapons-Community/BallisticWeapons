//=============================================================================
// A800SkrithMinigunParams_PrimaryEffect_projectile.
//
// The values most A800SkrithMinigun PrimaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class A800SkrithMinigunParams_PrimaryEffect_projectile extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SWC_Pro.A73NewProjectile'
	SpawnOffset=(X=1.000000,Y=5.000000,Z=-5.000000)
	Speed=5500.000000
	MaxSpeed=14000.000000
	AccelSpeed=100000.000000
	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitter'
	FireSound=(Sound=SoundGroup'BWBP_SWC_Sounds.A800.A800-Fire',Slot=SLOT_Interact,bNoOverride=False)
	Chaos=0.100000
	WarnTargetPct=0.200000
}
