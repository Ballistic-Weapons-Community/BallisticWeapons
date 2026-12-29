//=============================================================================
// BRINKAssaultRifleParams_SecondaryEffect.
//
// The values most BRINKAssaultRifle SecondaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class BRINKAssaultRifleParams_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SWC_Pro.BRINKRocket'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	Speed=600.000000
	MaxSpeed=14000.000000
	Damage=100
	DamageRadius=500.000000
	MomentumTransfer=20000.000000
	MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.LAW.LAW-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	Recoil=1024.000000
	Chaos=0.500000
	SplashDamage=True
	RecommendSplashDamage=True
	BotRefireRate=0.300000
	WarnTargetPct=0.600000
}
