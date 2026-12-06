//=============================================================================
// M763Params_SecondaryEffect_instant.
//
// The values most M763 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M763Params_SecondaryEffect_instant extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=768.000000,Max=768.000000)
	RangeAtten=0.25
	Damage=35
	DamageType=Class'BallisticProV55.DTM763Shotgun'
	DamageTypeHead=Class'BallisticProV55.DTM763ShotgunHead'
	DamageTypeArm=Class'BallisticProV55.DTM763Shotgun'
	PenetrateForce=100
	bPenetrate=True
	FlashScaleFactor=2.000000
	Recoil=1280.000000
	Chaos=0.500000
	BotRefireRate=0.3
	WarnTargetPct=0.75
	FireSound=(Sound=Sound'BW_Core_WeaponSound.M763.M763Fire1',Volume=1.300000)
}
