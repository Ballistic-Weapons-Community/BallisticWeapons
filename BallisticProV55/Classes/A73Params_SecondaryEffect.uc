//=============================================================================
// A73Params_SecondaryEffect.
//
// The values most A73 SecondaryEffect blocks share (6 blocks in Classic, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class A73Params_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
	AccelSpeed=8000.000000
	MomentumTransfer=2000.000000
	MaxDamageGainFactor=1.00
	DamageGainStartTime=0.05
	DamageGainEndTime=0.7
	Recoil=960.000000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.NovaStaff.Nova-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	WarnTargetPct=0.500000
}
