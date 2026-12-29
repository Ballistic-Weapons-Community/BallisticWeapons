//=============================================================================
// HydraParams_PrimaryEffect.
//
// The values most Hydra PrimaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class HydraParams_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_APC_Pro.HydraRocket'
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-3.000000)
	Speed=2000.000000
	MaxSpeed=25000.000000
	AccelSpeed=5000.000000
	MomentumTransfer=75000.000000
	MuzzleFlashClass=Class'BWBP_APC_Pro.HydraFlashEmitter'
	Recoil=64.000000
	Chaos=0.500000
	BotRefireRate=0.5
	WarnTargetPct=0.8
	FireSound=(Sound=SoundGroup'BWBP_APC_Sounds.Launcher.Launcher-Fire',Volume=1.700000)
}
