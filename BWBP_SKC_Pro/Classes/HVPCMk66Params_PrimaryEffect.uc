//=============================================================================
// HVPCMk66Params_PrimaryEffect.
//
// The values most HVPCMk66 PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class HVPCMk66Params_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SKC_Pro.HVPCMk66Projectile'
	SpawnOffset=(X=100.000000,Y=10.000000,Z=-9.000000)
	Damage=500.000000
	MuzzleFlashClass=Class'BWBP_SKC_Pro.BFGFlashEmitter'
	Recoil=820.000000
	Chaos=0.600000
	WarnTargetPct=0.200000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.BFG.BFG-Fire',Volume=4.500000,Slot=SLOT_Interact,bNoOverride=False)
}
