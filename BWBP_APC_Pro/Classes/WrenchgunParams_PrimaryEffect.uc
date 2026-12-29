//=============================================================================
// WrenchgunParams_PrimaryEffect.
//
// The values most Wrenchgun PrimaryEffect blocks share (3 blocks in Arena, Classic, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class WrenchgunParams_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_APC_Pro.WrenchgunWrenchShot'
	SpawnOffset=(X=12.000000,Y=10.000000,Z=-15.000000)
	Damage=12
	MomentumTransfer=17000.000000
	MuzzleFlashClass=Class'BallisticProV55.MRT6FlashEmitter'
	Recoil=1100.000000
	Inaccuracy=(X=440,Y=220)
	Chaos=1
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.Redwood.Redwood-Fire',Volume=1.200000)
}
