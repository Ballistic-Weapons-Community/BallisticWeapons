//=============================================================================
// HVPCMk66Params_SecondaryEffect.
//
// The values most HVPCMk66 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class HVPCMk66Params_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SKC_Pro.HVPCMk66ProjectileSmall'
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
	MomentumTransfer=12500.000000
	MuzzleFlashClass=Class'BallisticProV55.RSNovaFastMuzzleFlash'
	Recoil=100.000000
	Chaos=0.050000
	WarnTargetPct=0.200000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.BFG.BFG-SmallFire',Volume=2.000000,Slot=SLOT_Interact,bNoOverride=False)
}
