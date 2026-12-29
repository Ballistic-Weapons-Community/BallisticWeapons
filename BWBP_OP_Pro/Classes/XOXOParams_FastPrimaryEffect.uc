//=============================================================================
// XOXOParams_FastPrimaryEffect.
//
// The values most XOXO FastPrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class XOXOParams_FastPrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_OP_Pro.XOXOProjectile'
	SpawnOffset=(X=40.000000,Y=8.000000,Z=-10.000000)
	DamageRadius=48.000000
	MomentumTransfer=-1000.000000
	MuzzleFlashClass=Class'BWBP_OP_Pro.XOXOFlashEmitter'
	FireSound=(Sound=Sound'BWBP_OP_Sounds.XOXO.XOXO-Fire',Slot=SLOT_Interact,bNoOverride=False)
	Recoil=160.000000
	Chaos=0.060000
	WarnTargetPct=0.200000
}
