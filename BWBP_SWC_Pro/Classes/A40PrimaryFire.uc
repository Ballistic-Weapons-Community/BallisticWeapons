// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=be3368b57ffa
//=============================================================================
// A42PrimaryFire.
//
// Rapid fire projectiles. Ammo regen timer is also here.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A40PrimaryFire extends BallisticProProjectileFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated event ModeDoFire()
{
	//log("In modedofire");
	if (Weapon.GetFireMode(1).IsFiring() || A40SkrithPistol(Weapon).HeatLevel >= 10)
		return;
	if (FRand() > 0.5)
		FireAnim = 'Fire1';
	else
		FireAnim = 'Fire2';
	super.ModeDoFire();
}

// Get aim then spawn projectile
function DoFireEffect()
{
	A40SkrithPistol(Weapon).AddHeat(0.35, 0);
	Super.DoFireEffect();

}


function PlayFiring()
{
	
	Super.PlayFiring();
	if (level.NetMode == NM_Client)
	{
		A40SkrithPistol(Weapon).AddHeat(0.35, 0);
	}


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
		//log("A");
		return false;		// Will weapon mode allow further firing
	}
	if (!bUseWeaponMag || BW.bNoMag)
	{
		//log("B");
		if(!Super.AllowFire())
		{
			//log("C");
			if (DryFireSound.Sound != None)
				Weapon.PlayOwnedSound(DryFireSound.Sound,DryFireSound.Slot,DryFireSound.Volume,DryFireSound.bNoOverride,DryFireSound.Radius,DryFireSound.Pitch,DryFireSound.bAtten);
			return false;	// Does not use ammo from weapon mag. Is there ammo in inventory
		}
	}
	else if (BW.MagAmmo < AmmoPerFire)
	{
		//log("D");
		if (!bPlayedDryFire && DryFireSound.Sound != None)
		{
			//log("E");
			Weapon.PlayOwnedSound(DryFireSound.Sound,DryFireSound.Slot,DryFireSound.Volume,DryFireSound.bNoOverride,DryFireSound.Radius,DryFireSound.Pitch,DryFireSound.bAtten);
			bPlayedDryFire=true;
		}
		if (bDryUncock)
		{
			//log("F");
			BW.bNeedCock=true;
		}	
		BW.bNeedReload = BW.MayNeedReload(ThisModeNum, 0);
		//log("G");
		BW.EmptyFire(ThisModeNum);
		return false;		// Is there ammo in weapon's mag
	}
	else if (BW.bNeedReload)
	{
		//log("H");
		return false;
	}
	else if (BW.bNeedCock)
	{
		//log("I");
		return false;		// Is gun cocked
    	}
	//log("J");
	return true;
}
defaultproperties
{
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-7.000000)
	MuzzleFlashClass=Class'BallisticProV55.A42FlashEmitter'
	XInaccuracy=8.000000
	YInaccuracy=4.000000
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73Fire',Slot=SLOT_Interact,bNoOverride=False)
	bPawnRapidFireAnim=True
	FireEndAnim=
	TweenTime=0.000000
	FireRate=0.100000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_A40Charge'
	AmmoPerFire=5
	ShakeRotMag=(X=32.000000,Y=8.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=1.500000
	ShakeOffsetMag=(X=-3.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=1.500000
	ProjectileClass=Class'BWBP_SWC_Pro.A40Projectile'
	WarnTargetPct=0.300000
}
