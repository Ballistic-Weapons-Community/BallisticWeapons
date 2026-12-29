//=============================================================================
// M7A3Params_SecondaryEffect.
//
// The values most M7A3 SecondaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M7A3Params_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_JCF_Pro.M7A3TazerProj'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	Speed=10240.000000
	Damage=5
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.Tazer.BloodhoundTazerFire',Volume=2.250000)
}
