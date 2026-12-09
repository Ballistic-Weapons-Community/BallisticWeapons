// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=06e9467fde9e
//=============================================================================
// Fifty9PrimaryFire.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class Fifty6SecondaryFire extends BallisticProInstantFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
function PlayFiring()
{
	if (Fifty6MachinePistol(Weapon).IdleAnim == Fifty6MachinePistol(Weapon).Default.IdleAnim)
	{	
		Fifty6MachinePistol(Weapon).IdleAnim ='IdleAltFire';//BW.IdleAnim
		Fifty6MachinePistol(Weapon).SightOffset.X = Fifty6MachinePistol(Weapon).Default.AltSightOffset.X;
		Fifty6MachinePistol(Weapon).SightOffset.Y = Fifty6MachinePistol(Weapon).Default.AltSightOffset.Y;
		Fifty6MachinePistol(Weapon).SightOffset.Z = Fifty6MachinePistol(Weapon).Default.AltSightOffset.Z;
	}

	super.PlayFiring();



}

//Spawn shell casing for first person
/*
     Damage=(Min=16.000000,Max=26.000000)
     DamageHead=(Min=44.000000,Max=90.000000)
     DamageLimb=(Min=8.000000,Max=14.000000)
*/
defaultproperties
{
	Damage=(Min=12.000000,Max=22.000000)
	RangeAtten=0.600000
	WaterRangeAtten=0.300000
	DamageType=Class'BWBP_SWC_Pro.DTFifty6SMG'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTFifty6SMGHead'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTFifty6SMG'
	KickForce=5000
	PenetrateForce=135
	bPenetrate=True
	ClipFinishSound=(Sound=Sound'BW_Core_WeaponSound.Misc.ClipEnd-2',Volume=0.800000,Radius=48.000000,bAtten=True)
	DryFireSound=(Sound=Sound'BW_Core_WeaponSound.Misc.DryPistol',Volume=0.700000)
	bDryUncock=True
	MuzzleFlashClass=Class'BallisticProV55.Fifty9FlashEmitter'
	FlashScaleFactor=0.600000
	BrassClass=Class'BWBP_SWC_Pro.Brass_UziDown'
	BrassOffset=(X=-18.000000,Z=-8.000000)
	XInaccuracy=64.000000
	YInaccuracy=64.000000
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.UZI.UZI-Fire',Volume=0.900000)
	bPawnRapidFireAnim=True
	PreFireAnim="PreAltFire"
	FireAnim="AltFire"
	TweenTime=0.200000
	FireRate=0.045000
	AmmoClass=Class'BallisticProV55.Ammo_9mm'
	ShakeRotMag=(X=64.000000,Y=32.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=2.000000
	ShakeOffsetMag=(X=-3.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=1.500000
}
