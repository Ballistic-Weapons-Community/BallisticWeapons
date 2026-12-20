// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=e893ac9469d1
//=============================================================================
// A909SecondaryFire.
//
// Secondary for the A909 holds back the blades until released for a slower,
// but deadlier stab.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class KnucklesSecondaryFire extends BallisticMeleeFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
event ModeDoFire()
{
	local float f;

	Super.ModeDoFire();

	f = FRand();
	if (f > 0.66)
	{
		PreFireAnim = 'PrepBigHack1';
		FireAnim = 'BigHack1';
	}
	else if (f > 0.33)
	{
		PreFireAnim = 'PrepBigHack2';
		FireAnim = 'BigHack2';
	}
	else
	{
		PreFireAnim = 'PrepBigHack3';
		FireAnim = 'BigHack3';
	}
}

simulated function bool HasAmmo()
{
	return true;
}
defaultproperties
{
	SwipePoints(0)=(offset=(Pitch=0,Yaw=3000))
	SwipePoints(1)=(offset=(Pitch=0,Yaw=1500))
	SwipePoints(2)=(offset=(Pitch=0,Yaw=0))
	SwipePoints(3)=(Weight=4,offset=(Yaw=-1500))
	SwipePoints(4)=(Weight=2,offset=(Pitch=0,Yaw=3000))
	WallHitPoint=1
	NumSwipePoints=5
	TraceRange=(Min=55.000000,Max=55.000000)
	Damage=(Min=50.000000,Max=100.000000)
	DamageType=Class'BWBP_SWC_Pro.DTKnuckles'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTKnucklesHead'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTKnucklesLimb'
	KickForce=100
	HookStopFactor=1.700000
	HookPullForce=100.000000
	bReleaseFireOnDie=False
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.M763.M763Swing',Radius=32.000000,bAtten=True)
	bAISilent=True
	bFireOnRelease=True
	PreFireAnim="PrepBigHack3"
	FireAnim="BigHack3"
	FireRate=0.300000
	AmmoClass=Class'BallisticProV55.Ammo_Knife'
	AmmoPerFire=0
	ShakeRotMag=(X=64.000000,Y=384.000000)
	ShakeRotRate=(X=3500.000000,Y=3500.000000,Z=3500.000000)
	ShakeRotTime=2.000000
	BotRefireRate=0.800000
	WarnTargetPct=0.050000
}
