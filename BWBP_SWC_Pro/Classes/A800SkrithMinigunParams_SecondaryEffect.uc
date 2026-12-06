//=============================================================================
// A800SkrithMinigunParams_SecondaryEffect.
//
// The values most A800SkrithMinigun SecondaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class A800SkrithMinigunParams_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SWC_Pro.A800StickyBombProjectile'
	SpawnOffset=(X=400.000000,Y=7.000000,Z=-9.000000)
	Speed=1000.000000
	MaxSpeed=2000.000000
	AccelSpeed=8000.000000
	DamageRadius=384.000000
	MomentumTransfer=50000.000000
	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitter'
	FireSound=(Sound=Sound'BWBP_SWC_Sounds.A800.A800-AltFire2',Slot=SLOT_Interact,bNoOverride=False)
	Recoil=650.000000
	Chaos=0.500000
	WarnTargetPct=0.200000
}
