//=============================================================================
// SkrithStaffParams_SlowPrimaryEffect.
//
// The values most SkrithStaff SlowPrimaryEffect blocks share (3 blocks in Arena, Classic, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SkrithStaffParams_SlowPrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SWC_Pro.SkrithStaffPower'
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
	Speed=90.000000
	MaxSpeed=2000.000000
	AccelSpeed=16000.000000
	Damage=90
	DamageRadius=270.000000
	MomentumTransfer=150.000000
	MuzzleFlashClass=Class'BWBP_SWC_Pro.SkrithStaffBoltFlashEmitter'
	FlashScaleFactor=0.200000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.A73E.A73E-Power',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	Recoil=241.000000
	Chaos=0.020000
	WarnTargetPct=0.200000
}
