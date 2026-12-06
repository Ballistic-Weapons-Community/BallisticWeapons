//=============================================================================
// XOXOParams_LustPrimaryEffect.
//
// The values most XOXO LustPrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class XOXOParams_LustPrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	Damage=120
	MomentumTransfer=4000.000000
	MuzzleFlashClass=Class'BWBP_OP_Pro.XOXOFlashEmitter'
	FireSound=(Sound=Sound'BWBP_OP_Sounds.XOXO.XOXO-Shockwave',Slot=SLOT_Interact,bNoOverride=False)
	Recoil=0.000000
	Chaos=0.060000
	WarnTargetPct=0.200000
	RecommendSplashDamage=True
}
