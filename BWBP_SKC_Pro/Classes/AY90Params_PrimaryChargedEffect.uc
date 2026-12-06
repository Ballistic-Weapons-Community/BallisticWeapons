//=============================================================================
// AY90Params_PrimaryChargedEffect.
//
// The values most AY90 PrimaryChargedEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AY90Params_PrimaryChargedEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SKC_Pro.AY90BoltProjectileFast'
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
	MaxSpeed=10000.000000
	AccelSpeed=90000.000000
	HeadMult=2.000000
	Damage=250
	DamageRadius=250.000000
	MomentumTransfer=30000.000000
	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitter'
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.SkrithBow.SkrithBow-BoltBlast',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	Recoil=256.000000
	Chaos=-1.0
	WarnTargetPct=0.200000
}
