//=============================================================================
// A73Params_PowerEffect.
//
// The values most A73 PowerEffect blocks share (6 blocks in Comp, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class A73Params_PowerEffect extends ProjectileEffectParams;

defaultproperties
{
	SpawnOffset=(X=30.000000,Y=5.000000,Z=-8.000000)
	AccelSpeed=0.000000
	MomentumTransfer=2000.000000
	MaxDamageGainFactor=1.00
	DamageGainStartTime=0.05
	DamageGainEndTime=0.7
	Recoil=1536.000000
	Chaos=0.500000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.NovaStaff.Nova-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	WarnTargetPct=0.500000
}
