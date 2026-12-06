//=============================================================================
// AkeronParams_SecondaryEffect.
//
// The values most Akeron SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AkeronParams_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_OP_Pro.AkeronRocket'
	SpawnOffset=(X=50.000000,Y=10.000000,Z=-3.000000)
	Speed=4000.000000
	MaxSpeed=35000.000000
	AccelSpeed=100000.000000
	MomentumTransfer=70000.000000
	MuzzleFlashClass=Class'BallisticProV55.G5FlashEmitter'
	Recoil=64.000000
	Chaos=0.500000
	BotRefireRate=0.500000
	WarnTargetPct=0.300000
	FireSound=(Sound=Sound'BWBP_OP_Sounds.Akeron.Akeron-Fire')
}
