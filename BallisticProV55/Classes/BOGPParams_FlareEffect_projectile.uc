//=============================================================================
// BOGPParams_FlareEffect_projectile.
//
// The values most BOGP FlareEffect blocks share (3 blocks in Classic, Comp, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class BOGPParams_FlareEffect_projectile extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BallisticProV55.BOGPFlare'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	Speed=5500.000000
	MaxSpeed=7500.000000
	AccelSpeed=100000.000000
	Damage=50.000000
	DamageRadius=64.000000
	MomentumTransfer=0.000000
	MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
	Chaos=0.700000
	Inaccuracy=(X=64,Y=64)
	FireSound=(Sound=Sound'BW_Core_WeaponSound.BOGP.BOGP_FlareFire',Volume=2.000000,Radius=255.000000,Pitch=1.000000,bNoOverride=True)
	WarnTargetPct=0.100000
	BotRefireRate=0.300000
}
