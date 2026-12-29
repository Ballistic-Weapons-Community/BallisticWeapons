//=============================================================================
// E5Params_SniperEffect.
//
// The values most E5 SniperEffect blocks share (3 blocks in Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class E5Params_SniperEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_APC_Pro.E5Projectile_Snpr'
	SpawnOffset=(X=20.000000,Y=9.000000,Z=-9.000000)
	MuzzleFlashClass=Class'BWBP_APC_Pro.E5FlashEmitter'
	Speed=5500.000000
	MaxSpeed=50000.000000
	AccelSpeed=100000.000000
	Damage=50.000000
	DamageRadius=64.000000
	FlashScaleFactor=0.750000
	Chaos=0.350000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.VPR.VPR-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	Recoil=768.000000
	WarnTargetPct=0.1
	BotRefireRate=0.99
}
