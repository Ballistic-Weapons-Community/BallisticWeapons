//=============================================================================
// AY90Params_PrimaryEffect.
//
// The values most AY90 PrimaryEffect blocks share (3 blocks in Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AY90Params_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SKC_Pro.AY90BoltProjectile'
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
	Speed=6000.000000
	MaxSpeed=35000.000000
	AccelSpeed=90000.000000
	DamageRadius=230.000000
	Damage=150
	MomentumTransfer=30000.000000
	HeadMult=2.000000
	LimbMult=0.500000
	SpreadMode=FSM_Rectangle
	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitter'
	FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.SkrithBow.SkrithBow-BoltShot',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	Recoil=256.000000
	Chaos=-1.0
	Inaccuracy=(X=9,Y=6)
	WarnTargetPct=0.200000
}
