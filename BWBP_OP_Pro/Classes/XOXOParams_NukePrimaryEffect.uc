//=============================================================================
// XOXOParams_NukePrimaryEffect.
//
// The values most XOXO NukePrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class XOXOParams_NukePrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_OP_Pro.XOXONukeProjectile'
	SpawnOffset=(X=40.000000,Y=8.000000,Z=-10.000000)
	MaxSpeed=4500.000000
	AccelSpeed=100000.000000
	MomentumTransfer=100.000000
	MuzzleFlashClass=Class'BWBP_OP_Pro.XOXOFlashEmitter'
	FireSound=(Sound=Sound'BWBP_OP_Sounds.XOXO.XOXO-Sexplosion-Fire',Slot=SLOT_Interact,bNoOverride=False)
	Recoil=1024.000000
	Chaos=1.000000
	WarnTargetPct=0.200000
	SplashDamage=True
	RecommendSplashDamage=True
}
