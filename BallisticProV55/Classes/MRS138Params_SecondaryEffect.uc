//=============================================================================
// MRS138Params_SecondaryEffect.
//
// The values most MRS138 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MRS138Params_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BallisticProV55.MRS138TazerProj'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	Speed=12800.000000
	MaxSpeed=12800.000000
	BotRefireRate=0.3
	WarnTargetPct=0.5
	FireSound=(Sound=Sound'BW_Core_WeaponSound.Tazer.BloodhoundTazerFire',Volume=2.250000)
}
