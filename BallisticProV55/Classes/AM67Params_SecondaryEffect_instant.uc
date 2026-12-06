//=============================================================================
// AM67Params_SecondaryEffect_instant.
//
// The values most AM67 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AM67Params_SecondaryEffect_instant extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=1500.000000,Max=6000.000000)
	WaterTraceRange=4200.0
	DecayRange=(Min=0.0,Max=0.0)
	RangeAtten=0.10000
	Damage=8.0
	HeadMult=2.5
	LimbMult=0.375
	DamageType=Class'BallisticProV55.DTAM67Laser'
	DamageTypeHead=Class'BallisticProV55.DTAM67LaserHead'
	DamageTypeArm=Class'BallisticProV55.DTAM67Laser'
	PenetrateForce=10
	bPenetrate=True
	PDamageFactor=0.6
	WallPDamageFactor=0.4
	MuzzleFlashClass=Class'BallisticProV55.GRS9LaserFlashEmitter'
	FlashScaleFactor=0.700000
	SpreadMode=FSM_Rectangle
	FireSound=(Sound=Sound'BW_Core_WeaponSound.Glock.Glk-LaserFire')
	Recoil=0.0
	Chaos=0.000000
	Inaccuracy=(X=2,Y=2)
	BotRefireRate=0.999000
	WarnTargetPct=0.010000
}
