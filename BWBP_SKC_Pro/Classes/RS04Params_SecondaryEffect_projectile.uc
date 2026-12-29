//=============================================================================
// RS04Params_SecondaryEffect_projectile.
//
// The values most RS04 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RS04Params_SecondaryEffect_projectile extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SKC_Pro.RS04Projectile_Sensor'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	AccelSpeed=8000.000000
	Speed=2240.000000
	MaxSpeed=10000.000000
	Damage=35
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.Tazer.BloodhoundTazerFire',Volume=2.250000)
}
