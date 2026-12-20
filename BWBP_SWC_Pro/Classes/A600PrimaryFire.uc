// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=df4272f4dd35
//=============================================================================
// A73PrimaryFire.
//
// A73 primary fire is a fast moving projectile that goes through enemies and
// isn't hard to spot
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A600PrimaryFire extends BallisticProInstantFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
var() float ChargeTime;
var() Sound	ChargeSound;

simulated event ModeTick(float DT)
{
	Super.ModeTick(DT);

	if (Weapon.SoundPitch != 56)
	{
		if (Instigator.DrivenVehicle!=None)
			Weapon.SoundPitch = 56;
		else
			Weapon.SoundPitch = Max(56, Weapon.SoundPitch - 8*DT);
	}
}

function PlayFiring()
{
	if (BW.AmmoAmount(0) < AmmoPerFire || BW.MagAmmo < AmmoPerFire)
		return;

	Super.PlayFiring();

	Weapon.SoundPitch = Min(150, Weapon.SoundPitch + 8);
}


simulated function PlayPreFire()
{
	Weapon.AmbientSound = ChargeSound;
	Weapon.SoundPitch = 56;
	if (!BW.bScopeView)
		BW.SafeLoopAnim('Idle', 1.0, TweenTime, ,"IDLE");
}
// The shot's damage and push scale with the charge (hold time over ChargeTime), as in BW 2.5
function float ResolveDamageFactors(Actor Other, vector TraceStart, vector HitLocation, int PenetrateCount, int WallCount, int WallPenForce, Vector WaterHitLocation)
{
	local float f;

	f = 1;
	if (ChargeTime > 0)
		f = FMin(HoldTime, ChargeTime) / ChargeTime;
	KickForce = f * default.KickForce;
	return super.ResolveDamageFactors(Other, TraceStart, HitLocation, PenetrateCount, WallCount, WallPenForce, WaterHitLocation) * f;
}

simulated function ModeHoldFire()
{
	if (BW.AmmoAmount(0) < AmmoPerFire || BW.MagAmmo < AmmoPerFire)
		return;
	Instigator.AmbientSound = ChargeSound;
	Instigator.SoundVolume = 255;
	Instigator.SoundPitch = 56;
	ChargeTime = Default.ChargeTime;
	Super.ModeHoldFire();
}


simulated event ModeDoFire()
{
	//local float f;

	if (HoldTime < ChargeTime || BW.AmmoAmount(0) < AmmoPerFire || BW.MagAmmo < AmmoPerFire)
	{
		HoldTime = 0;
		ChargeTime = 0;
		return;
	}

	//f = (FMin(HoldTime, ChargeTime) / ChargeTime) * default.AmmoPerFire;
	//AmmoPerFire = f;
	Weapon.AmbientSound = None;
	super.ModeDoFire();
}



// Check if there is ammo in clip if we use weapon's mag or is there some in inventory if we don't
// Changed to prevent bug that stopped the pistols from firing
simulated function bool AllowFire()
{
	//log("In allowfire");
	//if (!CheckReloading())
	//	return false;		// Is weapon busy reloading
	if (!CheckWeaponMode())
	{
	//	log("A");
		return true;		// Will weapon mode allow further firing - changed from false to prevent online firing bugs
	}
	if (!bUseWeaponMag || BW.bNoMag)
	{
	//	log("B");
		if(!Super.AllowFire())
		{
	//		log("C");
			if (DryFireSound.Sound != None)
				Weapon.PlayOwnedSound(DryFireSound.Sound,DryFireSound.Slot,DryFireSound.Volume,DryFireSound.bNoOverride,DryFireSound.Radius,DryFireSound.Pitch,DryFireSound.bAtten);
			return false;	// Does not use ammo from weapon mag. Is there ammo in inventory
		}
	}
	else if (BW.MagAmmo < AmmoPerFire || BW.AmmoAmount(0) < AmmoPerFire)
	{
	//	log("D");
		HoldTime = 0;
		ChargeTime = 0;
		if (!bPlayedDryFire && DryFireSound.Sound != None)
		{
	//		log("E");
			Weapon.PlayOwnedSound(DryFireSound.Sound,DryFireSound.Slot,DryFireSound.Volume,DryFireSound.bNoOverride,DryFireSound.Radius,DryFireSound.Pitch,DryFireSound.bAtten);
			bPlayedDryFire=true;
		}
		/*if (bDryUncock)
		{
			log("F");
			BW.bNeedCock=true;
		}*/	
		BW.bNeedReload = BW.MayNeedReload(ThisModeNum, 0);
	//	log("G");
		BW.EmptyFire(ThisModeNum);
		return false;		// Is there ammo in weapon's mag
	}
	else if (BW.bNeedReload)
	{
	//	log("H");
		return false;
	}
	else if (BW.bNeedCock)
	{
	//	log("I");
		return false;		// Is gun cocked
    	}
	//log("J");
	return true;
}

// Checks if gun has fired too much for weapon mode. (e.g. more than one shot for single fire
// or more than the amount allowed in a burst) Returns false if it has
simulated function bool CheckWeaponMode()
{
	if (Instigator != None && AIController(Instigator.Controller) != None)
	{
		return true;
	}
	//else
		//log(BW.CheckWeaponMode(ThisModeNum));
	return BW.CheckWeaponMode(ThisModeNum);
}
defaultproperties
{
	ChargeTime=1.000000
	ChargeSound=Sound'BW_Core_WeaponSound.A42.A42-Charge'
	TraceRange=(Min=15000.000000,Max=15000.000000)
	Damage=(Min=120.000000,Max=140.000000)
	DamageType=Class'BWBP_SWC_Pro.DTA600SkrithBeam'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTA600SkrithBeamHead'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTA600SkrithBeam'
	KickForce=22500
	PenetrateForce=150
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.A42FlashEmitter'
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.A42.A42-SecFire',Volume=0.800000)
	bFireOnRelease=True
	FireEndAnim=
	TweenTime=0.000000
	FireRate=1.000000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_A600Charge'
	AmmoPerFire=20
	ShakeRotMag=(X=32.000000,Y=8.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=1.500000
	ShakeOffsetMag=(X=-3.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=1.500000
	WarnTargetPct=0.200000
}
