//=============================================================================
// AY90Params_PrimaryMaxEffect.
//
// The values most AY90 PrimaryMaxEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AY90Params_PrimaryMaxEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SKC_Pro.AY90BoltProjectileSuper'
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
	MaxSpeed=1000000.000000
	HeadMult=2.000000
	DamageRadius=832.000000
	MomentumTransfer=30000.000000
	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitter'
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.SkrithBow.SkrithBow-BoltBlastMax',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	Chaos=-1.0
	WarnTargetPct=0.200000
}
