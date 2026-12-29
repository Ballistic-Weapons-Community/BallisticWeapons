//=============================================================================
// HVPCMk5Params_SecondaryEffect.
//
// The values most HVPCMk5 SecondaryEffect blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class HVPCMk5Params_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	AccelSpeed=150000.000000
	DamageRadius=122.000000
	MomentumTransfer=12500.000000
	MuzzleFlashClass=Class'BWBP_SKC_Pro.A48FlashEmitter'
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.XavPlas.Xav-FireAlt',Volume=2.000000,Slot=SLOT_Interact,bNoOverride=False)
	WarnTargetPct=0.200000
	Heat=0.3
}
