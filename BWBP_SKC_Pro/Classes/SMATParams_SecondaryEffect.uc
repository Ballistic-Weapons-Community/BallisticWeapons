//=============================================================================
// SMATParams_SecondaryEffect.
//
// The values most SMAT SecondaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SMATParams_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SKC_Pro.SMATGrenade'
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-3.000000)
	Speed=100.000000
	MaxSpeed=100.000000
	AccelSpeed=100.000000
	DamageRadius=768.000000
	MomentumTransfer=90000.000000
	MuzzleFlashClass=Class'BallisticProV55.G5FlashEmitter'
	FireSound=(Sound=Sound'BW_Core_WeaponSound.BX5.BX5-Jump',Volume=9.600000,Slot=SLOT_Interact,bNoOverride=False)
	Recoil=768.000000
	Chaos=-1.0
	BotRefireRate=0.5
	WarnTargetPct=0.300000
}
