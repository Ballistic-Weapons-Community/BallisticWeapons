// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=6548b9110799
//=============================================================================
// M50SecondaryFire.
//
// A grenade that bonces off walls and detonates a certain time after impact
// Good for scaring enemies out of dark corners and not much else
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class SARDSecondaryFire extends BallisticProInstantFire;

var   SARDCamera	FireCam;	

function DoFireEffect()
{
    /*local Vector StartTrace;
    local Rotator Aim;

	Aim = GetFireAim(StartTrace);
	Aim = Rotator(GetFireSpread() >> Aim);

	DoTrace(StartTrace, Aim);*/

	Super.DoFireEffect();

	//if (FireCam == None && SARDAssaultRifle(BW).Camera != None)
	//	FireCam = SARDAssaultRifle(BW).Camera;

	log("SARD Camera is : "$FireCam);
	if (/*Instigator.IsLocallyControlled() && */FireCam != None && !FireCam.bBusted)
	{
		log("SARDSecondaryFire - in DoFireEffect if");
		log("SARD Camera is : "$FireCam);
		//FireCam.GotoState('ProjectileMode');
		FireCam.DoFireEffect();
		
	}
	log("SARDSecondaryFire - at end of do fire effect");
//SARDAssaultRifle(Weapon).GotoState('PlasmaBeam');//ShootCamera();//Camera.DoFireEffect();
}
defaultproperties
{
	TraceRange=(Min=0.000000,Max=0.000000)
	bUseWeaponMag=False
	FlashBone="tip2"
	bModeExclusive=False
	PreFireAnim=
	FireAnim="Idle"
	FireForce="AssaultRifleAltFire"
	FireRate=0.100000
	AmmoClass=Class'BallisticProV55.Ammo_556mm'
	AmmoPerFire=0
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
}
