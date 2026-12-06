//=============================================================================
// AY90Params_SecondaryEffect.
//
// The values most AY90 SecondaryEffect blocks share (4 blocks in Arena, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AY90Params_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'AY90WaveProjectile'
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
	AccelSpeed=70000.000000
	MomentumTransfer=150.000000
	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitter'
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.SkirthBow.SkrithBow-WaveFire',Volume=1.700000)
	Inaccuracy=(X=200,Y=10)
	WarnTargetPct=0.500000
}
