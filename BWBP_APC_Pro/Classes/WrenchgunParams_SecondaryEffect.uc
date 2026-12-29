//=============================================================================
// WrenchgunParams_SecondaryEffect.
//
// The values most Wrenchgun SecondaryEffect blocks share (3 blocks in Arena, Classic, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class WrenchgunParams_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_APC_Pro.WrenchgunWrench'
	SpawnOffset=(X=12.000000,Y=10.000000,Z=-15.000000)
	Speed=8500.000000
	MaxSpeed=8500.000000
	Damage=44
	MomentumTransfer=75000.000000
	MuzzleFlashClass=Class'BallisticProV55.MRT6FlashEmitter'
	Recoil=1100.000000
	Chaos=1
	Inaccuracy=(X=50,Y=25)
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.Redwood.SuperMagnum-Fire',Volume=1.200000)
}
