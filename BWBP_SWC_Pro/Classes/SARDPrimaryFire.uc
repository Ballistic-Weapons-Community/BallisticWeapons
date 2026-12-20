// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=3220fd4cb037
//=============================================================================
// M50PrimaryFire.
//
// Very automatic, bullet style instant hit. Shots are long ranged, powerful
// and accurate when used carefully. The dissadvantages are severely screwed up
// accuracy after firing a shot or two and the rapid rate of fire means ammo
// dissapeares quick.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class SARDPrimaryFire extends BallisticProInstantFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
defaultproperties
{
	TraceRange=(Min=12000.000000,Max=15000.000000)
	Damage=(Min=20.000000,Max=30.000000)
	WaterRangeAtten=0.800000
	DamageType=Class'BallisticProV55.DTM50Assault'
	DamageTypeHead=Class'BallisticProV55.DTM50AssaultHead'
	DamageTypeArm=Class'BallisticProV55.DTM50AssaultLimb'
	KickForce=20000
	PenetrateForce=150
	bPenetrate=True
	ClipFinishSound=(Sound=Sound'BW_Core_WeaponSound.Misc.ClipEnd-1',Volume=0.800000,Radius=48.000000,bAtten=True)
	DryFireSound=(Sound=Sound'BW_Core_WeaponSound.Misc.DryRifle',Volume=0.700000)
	bCockAfterEmpty=True
	MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter'
	FlashScaleFactor=2.000000
	BrassClass=Class'BallisticProV55.Brass_SAR'
	BrassBone="tip"
	BrassOffset=(X=-80.000000,Y=1.000000)
	XInaccuracy=2.000000
	YInaccuracy=2.000000
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.M50.M50Fire2',Volume=0.900000,Slot=SLOT_Interact,bNoOverride=False)
	bPawnRapidFireAnim=True
	bModeExclusive=False
	FireEndAnim=
	TweenTime=0.000000
	FireRate=0.100000
	AmmoClass=Class'BallisticProV55.Ammo_556mm'
	ShakeRotMag=(X=128.000000,Y=64.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=2.000000
	ShakeOffsetMag=(X=-20.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=2.000000
	WarnTargetPct=0.200000
	aimerror=900.000000
}
