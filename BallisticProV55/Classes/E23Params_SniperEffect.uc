//=============================================================================
// E23Params_SniperEffect.
//
// The values most E23 SniperEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class E23Params_SniperEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BallisticProV55.E23Projectile_Snpr'
	MuzzleFlashClass=Class'BallisticProV55.E23FlashEmitter'
	MaxSpeed=50000.000000
	AccelSpeed=100000.000000
	DamageRadius=64.000000
	FlashScaleFactor=0.750000
	Chaos=0.350000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.VPR.VPR-SRFire',Volume=1.300000,Slot=SLOT_Interact,bNoOverride=False)
	Recoil=768.000000
	WarnTargetPct=0.1
}
