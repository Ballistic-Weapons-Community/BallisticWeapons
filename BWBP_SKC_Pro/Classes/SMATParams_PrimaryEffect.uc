//=============================================================================
// SMATParams_PrimaryEffect.
//
// The values most SMAT PrimaryEffect blocks share (8 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SMATParams_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-3.000000)
	MomentumTransfer=90000.000000
	MuzzleFlashClass=Class'BallisticProV55.G5FlashEmitter'
	Recoil=1024.000000
	Chaos=-1.0
	BotRefireRate=0.5
	WarnTargetPct=0.300000
}
