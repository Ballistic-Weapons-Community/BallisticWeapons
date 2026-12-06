//=============================================================================
// A49Params_PrimaryEffect.
//
// The values most A49 PrimaryEffect blocks share (10 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class A49Params_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
	Speed=3000.000000
	MaxSpeed=15000.000000
	AccelSpeed=4000.000000
	MuzzleFlashClass=Class'BallisticProV55.A42FlashEmitter'
	FlashScaleFactor=1.200000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.Autolaser.AutoLaser-Fire',Volume=1.300000)
	WarnTargetPct=0.300000
}
