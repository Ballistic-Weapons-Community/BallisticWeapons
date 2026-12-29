//=============================================================================
// XOXOParams_BombPrimaryEffect.
//
// The values most XOXO BombPrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class XOXOParams_BombPrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_OP_Pro.XOXOBomb'
	SpawnOffset=(X=40.000000,Y=8.000000,Z=-10.000000)
	Speed=2500.000000
	MaxSpeed=2500.000000
	MomentumTransfer=-30000.000000
	MuzzleFlashClass=Class'BWBP_OP_Pro.XOXOFlashEmitter'
	FireSound=(Sound=Sound'BWBP_OP_Sounds.XOXO.XOXO-FireBig',Slot=SLOT_Interact,bNoOverride=False)
	Recoil=1024.000000
	WarnTargetPct=0.200000
	SplashDamage=True
}
