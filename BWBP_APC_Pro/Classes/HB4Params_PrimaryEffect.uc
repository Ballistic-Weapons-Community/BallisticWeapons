//=============================================================================
// HB4Params_PrimaryEffect.
//
// The values most HB4 PrimaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class HB4Params_PrimaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_APC_Pro.HB4PulseProjectile'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	Speed=2500.000000
	Damage=55
	DamageRadius=256.000000
	MuzzleFlashClass=Class'BWBP_APC_Pro.HB4FlashEmitter'
	Inaccuracy=(X=64,Y=64)
	WarnTargetPct=0.300000
	BotRefireRate=0.300000
	FlashScaleFactor=0.650000
	FireSound=(Sound=Sound'BWBP_APC_Sounds.EP110.EP110-Fire',Pitch=1.500000,Volume=9.200000)
}
