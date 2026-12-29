//=============================================================================
// SkrithStaffParams_RapidPrimaryEffect.
//
// The values most SkrithStaff RapidPrimaryEffect blocks share (3 blocks in Arena, Classic, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SkrithStaffParams_RapidPrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SWC_Pro.SkrithStaffProjectile'
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
	Speed=85.000000
	MaxSpeed=4500.000000
	AccelSpeed=100000.000000
	Damage=40
	DamageRadius=96.000000
	MomentumTransfer=150.000000
	MuzzleFlashClass=Class'BWBP_SWC_Pro.SkrithStaffBoltFlashEmitter'
	FlashScaleFactor=0.200000
	Recoil=102.000000
	Chaos=0.005000
	WarnTargetPct=0.200000
}
