// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=ca4615609976
//=============================================================================
// A909PrimaryFire.
//
// Rapid, two handed jabs with reasonable range. Everything is timed by notifys
// from the anims
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class KnucklesPrimaryFire extends BallisticMeleeFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
var() Array<name> 	SliceAnims;
var   int			SliceAnim;
var   bool			bFireNotified;

function PlayFiring()
{
    if (BW.FireCount > 0)
		FireAnim = SliceAnims[Rand(2)+1];
    else
        FireAnim = SliceAnims[0];
	Weapon.PlayAnim(FireAnim, FireAnimRate, TweenTime);

    ClientPlayForceFeedback(FireForce);  // jdf
    FireCount++;
}

event ModeDoFire()
{
    if (!AllowFire())
        return;

	if (!bFireNotified)
	{
		if (BW.FireCount < 1)
		{
			NextFireTime += FireRate;
			NextFireTime = FMax(NextFireTime, Level.TimeSeconds);
			PlayFiring();
			BW.FireCount++;
		}
		return;
	}
	bFireNotified=false;
	BW.FireCount++;

    if (MaxHoldTime > 0.0)
        HoldTime = FMin(HoldTime, MaxHoldTime);

    // server
    if (Weapon.Role == ROLE_Authority)
    {
        DoFireEffect();
        if ( (Instigator == None) || (Instigator.Controller == None) )
			return;
        if ( AIController(Instigator.Controller) != None )
            AIController(Instigator.Controller).WeaponFireAgain(BotRefireRate, true);
        Instigator.DeactivateSpawnProtection();
    }
	else
	{
		ApplyRecoil();
	}


	if (BallisticFireSound.Sound != None)
		Weapon.PlayOwnedSound(BallisticFireSound.Sound,BallisticFireSound.Slot,BallisticFireSound.Volume,BallisticFireSound.bNoOverride,BallisticFireSound.Radius,BallisticFireSound.Pitch,BallisticFireSound.bAtten);
    // client
    if (Instigator.IsLocallyControlled())
    {
        ShakeView();
//        PlayFiring();
        FlashMuzzleFlash();
        StartMuzzleSmoke();
    }
    else // server
    {
//        ServerPlayFiring();
    }

    Load = AmmoPerFire;
    HoldTime = 0;

    if (Instigator.PendingWeapon != Weapon && Instigator.PendingWeapon != None)
    {
        bIsFiring = false;
        Weapon.PutDown();
    }
}

simulated function bool HasAmmo()
{
	return true;
}
defaultproperties
{
	SliceAnims(0)="PrepHack"
	SliceAnims(1)="HackLoop1"
	SliceAnims(2)="HackLoop2"
	SwipePoints(0)=(offset=(Pitch=0))
	SwipePoints(1)=(offset=(Pitch=0))
	SwipePoints(2)=(offset=(Pitch=0))
	SwipePoints(4)=(offset=(Pitch=0))
	SwipePoints(5)=(offset=(Pitch=0))
	SwipePoints(6)=(offset=(Pitch=0))
	TraceRange=(Min=60.000000,Max=60.000000)
	Damage=(Min=7.500000,Max=15.000000)
	DamageType=Class'BWBP_SWC_Pro.DTKnuckles'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTKnucklesHead'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTKnucklesLimb'
	KickForce=100
	HookStopFactor=1.700000
	HookPullForce=100.000000
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.M763.M763Swing',Radius=32.000000,bAtten=True)
	bAISilent=True
	FireAnim="PrepHack"
	FireAnimRate=1.300000
	FireRate=0.350000
	AmmoClass=Class'BallisticProV55.Ammo_Knife'
	AmmoPerFire=0
	ShakeRotMag=(X=64.000000,Y=384.000000)
	ShakeRotRate=(X=3500.000000,Y=3500.000000,Z=3500.000000)
	ShakeRotTime=2.000000
	BotRefireRate=0.800000
	WarnTargetPct=0.050000
}
