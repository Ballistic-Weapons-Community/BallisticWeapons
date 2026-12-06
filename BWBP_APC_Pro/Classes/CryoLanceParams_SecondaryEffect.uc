//=============================================================================
// CryoLanceParams_SecondaryEffect.
//
// The values most CryoLance SecondaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class CryoLanceParams_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_APC_Pro.CryoLanceGrenade'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	Speed=1500.000000
	Damage=40
	DamageRadius=384.000000
	MomentumTransfer=0.000000
	MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
	Recoil=1024.000000
	Chaos=0.500000
	BotRefireRate=0.300000
	WarnTargetPct=0.600000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.LAW.LAW-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
}
