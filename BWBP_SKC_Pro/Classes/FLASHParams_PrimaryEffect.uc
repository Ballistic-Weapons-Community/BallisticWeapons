//=============================================================================
// FLASHParams_PrimaryEffect.
//
// The values most FLASH PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FLASHParams_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SKC_Pro.FLASHProjectile'
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-3.000000)
	Speed=4500.000000
	MomentumTransfer=10000.000000
	MuzzleFlashClass=Class'BallisticProV55.G5FlashEmitter'
	Recoil=1024.000000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.Misc.M202-FireInc',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
}
