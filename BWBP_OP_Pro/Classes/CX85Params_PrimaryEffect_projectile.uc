//=============================================================================
// CX85Params_PrimaryEffect_projectile.
//
// The values most CX85 PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class CX85Params_PrimaryEffect_projectile extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_OP_Pro.CX85Flechette'
	SpawnOffset=(X=20.000000,Y=9.000000,Z=-9.000000)
	Speed=10000.000000
	MaxSpeed=10000.000000
	AccelSpeed=1000.000000
	DamageRadius=8.000000
	MomentumTransfer=20000.000000
	MuzzleFlashClass=Class'BWBP_SKC_Pro.VSKSilencedFlash'
	FlashScaleFactor=1.350000
	Chaos=0.20000
	WarnTargetPct=0.200000
	FireSound=(Sound=SoundGroup'BWBP_OP_Sounds.CX85.CX85-Fire',Volume=1.500000,Slot=SLOT_Interact,bNoOverride=False)
}
