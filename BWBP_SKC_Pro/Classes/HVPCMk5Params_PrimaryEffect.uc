//=============================================================================
// HVPCMk5Params_PrimaryEffect.
//
// The values most HVPCMk5 PrimaryEffect blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class HVPCMk5Params_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	AccelSpeed=90000.000000
	MomentumTransfer=65000.000000
	MuzzleFlashClass=Class'BallisticProV55.HVCMk9RedMuzzleFlash'
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.XavPlas.Xav-Fire',Volume=2.500000,Slot=SLOT_Interact,bNoOverride=False)
	WarnTargetPct=0.200000
}
