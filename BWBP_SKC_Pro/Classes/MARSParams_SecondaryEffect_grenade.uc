//=============================================================================
// MARSParams_SecondaryEffect_grenade.
//
// The values most MARS SecondaryEffect blocks share (3 blocks in Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MARSParams_SecondaryEffect_grenade extends GrenadeEffectParams;

defaultproperties
{
	SpawnOffset=(X=35.000000,Y=5.000000,Z=-15.000000)
	Speed=2700.000000
	MaxSpeed=2700.000000
	Damage=80
	ImpactDamage=80
	MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
	Recoil=1024.000000
	Chaos=0.5
	BotRefireRate=0.3
	WarnTargetPct=0.5
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.LAW.LAW-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
}
