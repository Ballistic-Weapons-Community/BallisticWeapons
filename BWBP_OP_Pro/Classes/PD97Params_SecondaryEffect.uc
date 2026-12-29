//=============================================================================
// PD97Params_SecondaryEffect.
//
// The values most PD97 SecondaryEffect blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class PD97Params_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.Tazer.BloodhoundTazerFire',Volume=2.250000)
}
