//=============================================================================
// E5Params_MultiEffect.
//
// The values most E5 MultiEffect blocks share (3 blocks in Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class E5Params_MultiEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_APC_Pro.E5Projectile_SG'
	SpawnOffset=(X=20.000000,Y=9.000000,Z=-9.000000)
	MuzzleFlashClass=Class'BWBP_APC_Pro.E5FlashEmitter'
	AccelSpeed=60000.000000
	Damage=20.000000
	DamageRadius=64.000000
	MaxDamageGainFactor=0.00
	DamageGainEndTime=0.0
	FlashScaleFactor=0.750000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.MVPR.MVPR-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	Chaos=0.5
	Recoil=768
	WarnTargetPct=0.2
	BotRefireRate=0.99
}
