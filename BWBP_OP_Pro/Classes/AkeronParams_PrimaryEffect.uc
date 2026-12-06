//=============================================================================
// AkeronParams_PrimaryEffect.
//
// The values most Akeron PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AkeronParams_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-3.000000)
	MomentumTransfer=70000.000000
	MuzzleFlashClass=Class'BallisticProV55.G5FlashEmitter'
	Chaos=0.500000
	BotRefireRate=0.5
	WarnTargetPct=0.25
	FireSound=(Sound=Sound'BWBP_OP_Sounds.Akeron.Akeron-Fire')
}
