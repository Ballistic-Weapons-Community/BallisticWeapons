//=============================================================================
// AY90Params_SecondaryEffectNoCharge.
//
// The values most AY90 SecondaryEffectParamsNoCharge blocks share (3 blocks in Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AY90Params_SecondaryEffectNoCharge extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'AY90WaveProjectile'
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
	Speed=85.000000
	MaxSpeed=4500.000000
	AccelSpeed=70000.000000
	Damage=20
	DamageRadius=96.000000
	MomentumTransfer=150.000000
	HeadMult=2.5
	LimbMult=0.5
	RadiusFallOffType=RFO_Linear
	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitter'
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.SkirthBow.SkrithBow-WaveFire',Volume=1.700000)
	Recoil=0.0
	Chaos=-1.0
	Inaccuracy=(X=100,Y=10)
	WarnTargetPct=0.500000
}
