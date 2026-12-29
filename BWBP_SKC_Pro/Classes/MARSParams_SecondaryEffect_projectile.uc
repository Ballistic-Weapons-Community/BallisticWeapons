//=============================================================================
// MARSParams_SecondaryEffect_projectile.
//
// The values most MARS SecondaryEffect blocks share (10 blocks in Classic, Comp, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MARSParams_SecondaryEffect_projectile extends ProjectileEffectParams;

defaultproperties
{
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	Recoil=1024.000000
	Chaos=0.500000
	BotRefireRate=0.3
	WarnTargetPct=0.5
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.LAW.LAW-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
}
