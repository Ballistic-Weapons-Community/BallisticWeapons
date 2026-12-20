// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=81cb28dcf9c6
class A62SecondaryFire extends BallisticProInstantFire;

#exec OBJ LOAD FILE=WeaponSounds.uax
var A62ShieldEffect ShieldEffect;
var() float AmmoRegenTime;
var() float ChargeupTime;
var	  float RampTime;
var Sound ChargingSound;                // charging sound
var() byte	ShieldSoundVolume;


simulated function DestroyEffects()
{
    if ( Weapon.Role == ROLE_Authority )
    {
        if ( ShieldEffect != None )
            ShieldEffect.Destroy();
    }
    Super.DestroyEffects();
}

function DoFireEffect()
{
    local A62Attachment Attachment;

    Attachment = A62Attachment(BW.ThirdPersonActor);
    Instigator.AmbientSound = ChargingSound;
    Instigator.SoundVolume = ShieldSoundVolume;
   
    if( Attachment != None && Attachment.ShieldEffect3rd != None )
        Attachment.ShieldEffect3rd.bHidden = false;

	//log("A62Secondary - DoFireEffect:");
	//log("ShieldEffect3rd is: "$Attachment.ShieldEffect3rd);

    SetTimer(AmmoRegenTime, true);
}

function PlayFiring()
{
    ClientPlayForceFeedback("ShieldNoise");  // jdf
    SetTimer(AmmoRegenTime, true);
    BW.LoopAnim('Shield');
}

function StopFiring()
{
    local A62Attachment Attachment;
	//log("StopFiring");
    BW.GunLength = BW.default.GunLength;
    Attachment = A62Attachment(Weapon.ThirdPersonActor);
    Instigator.AmbientSound = None;
    Instigator.SoundVolume = Instigator.Default.SoundVolume;
    
    if( Attachment != None && Attachment.ShieldEffect3rd != None )
    {
        Attachment.ShieldEffect3rd.bHidden = true;
        StopForceFeedback( "ShieldNoise" );  // jdf
    }
	BW.PlayIdle();
    SetTimer(AmmoRegenTime, true);
}

function TakeHit(int Drain)
{
    if (ShieldEffect != None)
    {
        ShieldEffect.Flash(Drain);
    }

    SetBrightness(true);
}

function StartBerserk()
{
}

function StopBerserk()
{
}

function StartSuperBerserk()
{
}

function SetBrightness(bool bHit)
{
    local A62Attachment Attachment;
 	local float Brightness;

	Brightness = BW.MagAmmo;
	if ( RampTime < ChargeUpTime )
		Brightness *= RampTime/ChargeUpTime; 
    if (ShieldEffect != None)
    {
        ShieldEffect.SetBrightness(Brightness);
    }

    Attachment = A62Attachment(Weapon.ThirdPersonActor);
    if( Attachment != None )
        Attachment.SetBrightness(Brightness, bHit);
}

function DrawMuzzleFlash(Canvas Canvas)
{
    local Vector Loc;

    Super.DrawMuzzleFlash(Canvas);

    Loc = Weapon.GetBoneCoords('tip').Origin;
    
    if (ShieldEffect == None)
        ShieldEffect = BW.Spawn(class'A62ShieldEffect', instigator);

    if ( bIsFiring && BW.MagAmmo > 0 )
    {
	//log("In drawmuzzleflash");
	//log("ShieldEffect is: "$ShieldEffect);
        ShieldEffect.SetLocation( Loc );
        ShieldEffect.SetRotation( Instigator.GetViewRotation() );
        Canvas.DrawActor( ShieldEffect, false, false, Weapon.DisplayFOV );
    }
}

function Timer()
{
    if (!bIsFiring)
    {
		RampTime = 0;
      //  if ( !BW.AmmoMaxed(1) )
      //      BW.AddAmmo(1,1);
      //  else
	//log("In timer - not firing");
            SetTimer(0, false);//was uncommented
    }
    else
    {
	//log("In timer - else");
        if ( !BW.ConsumeMagAmmo(1,1) )
        {
            if (BW.ClientState == WS_ReadyToFire)
                BW.PlayIdle();
            StopFiring();
        }
        else
			RampTime += AmmoRegenTime;
    }
	
	SetBrightness(false);
}

simulated event ModeHoldFire()
{
	super.ModeHoldFire();
	BW.GunLength=1;
}

simulated event ModeDoFire()
{
    if (!AllowFire())
        return;
    if (bIsJammed)
    {
	//log("bIsJammed: "$bIsJammed);
    	if (BW.FireCount == 0)
    	{
    		bIsJammed=false;
			if (bJamWastesAmmo && Weapon.Role == ROLE_Authority)
			{
				ConsumedLoad += Load;
				Timer();
			}
	   		if (UnjamMethod == UJM_FireNextRound)
	   		{
		        NextFireTime += FireRate;
   			    NextFireTime = FMax(NextFireTime, Level.TimeSeconds);
				BW.FireCount++;
    			return;
    		}
    		if (!AllowFire())
		{
			//log("Not allowing fire");
    			return;
		}
    	}
    	else
    	{
	        NextFireTime += FireRate;
   		    NextFireTime = FMax(NextFireTime, Level.TimeSeconds);
    		return;
   		}
    }

	if (BW != None)
	{
		BW.bPreventReload=true;
		BW.FireCount++;

		if (BW.ReloadState != RS_None)
		{
			if (weapon.Role == ROLE_Authority)
				BW.bServerReloading=false;
			BW.ReloadState = RS_None;
		}
	}

    if (MaxHoldTime > 0.0)
        HoldTime = FMin(HoldTime, MaxHoldTime);

	ConsumedLoad += Load;
	SetTimer(FMin(0.1, FireRate/2), false);
    // server
    if (Weapon.Role == ROLE_Authority)
    {
//		Weapon.ConsumeAmmo(ThisModeNum, Load);
        DoFireEffect();
        if ( (Instigator == None) || (Instigator.Controller == None) )
			return;
        if ( AIController(Instigator.Controller) != None )
            AIController(Instigator.Controller).WeaponFireAgain(BotRefireRate, true);
//        Instigator.SpawnTime = -100000;
        Instigator.DeactivateSpawnProtection();
    }
	else
	{
		ApplyRecoil();
	}


    // client
    if (Instigator.IsLocallyControlled())
    {
        ShakeView();
        PlayFiring();
        FlashMuzzleFlash();
        StartMuzzleSmoke();
    }
    else // server
    {
        ServerPlayFiring();
    }

//    Weapon.IncrementFlashCount(ThisModeNum);

    // set the next firing time. must be careful here so client and server do not get out of sync
    if (bFireOnRelease)
    {
        if (bIsFiring)
            NextFireTime += MaxHoldTime + FireRate;
        else
            NextFireTime = Level.TimeSeconds + FireRate;
    }
    else
    {
        NextFireTime += FireRate;
        NextFireTime = FMax(NextFireTime, Level.TimeSeconds);
    }

    Load = AmmoPerFire;
    HoldTime = 0;

    if (Instigator.PendingWeapon != Weapon && Instigator.PendingWeapon != None)
    {
        bIsFiring = false;
        Weapon.PutDown();
    }

	if (BW != None)
	{
		BW.bNeedReload = BW.MayNeedReload(ThisModeNum, ConsumedLoad);
		if (bCockAfterFire || (bCockAfterEmpty && BW.MagAmmo - ConsumedLoad < 1))
			BW.bNeedCock=true;
	}
}


/*simulated function bool AllowFire()
{
	//log("AllowFire");
	if (!CheckReloading())
	{
		log("Busy reloading");
		return false;		// Is weapon busy reloading
	}
	if (!CheckWeaponMode())
	{
		log("Won't allow further firing");
		return false;		// Will weapon mode allow further firing
	}
	if (!bUseWeaponMag || BW.bNoMag)
	{
		log("No mag");
		if(!Super.AllowFire())
		{
			if (DryFireSound.Sound != None)
				Weapon.PlayOwnedSound(DryFireSound.Sound,DryFireSound.Slot,DryFireSound.Volume,DryFireSound.bNoOverride,DryFireSound.Radius,DryFireSound.Pitch,DryFireSound.bAtten);
			return false;	// Does not use ammo from weapon mag. Is there ammo in inventory
		}
	}
	else if (BW.MagAmmo < 1)//AmmoPerFire)
	{
		log("no ammo found - won't fire");
		if (!bPlayedDryFire && DryFireSound.Sound != None)
		{
			Weapon.PlayOwnedSound(DryFireSound.Sound,DryFireSound.Slot,DryFireSound.Volume,DryFireSound.bNoOverride,DryFireSound.Radius,DryFireSound.Pitch,DryFireSound.bAtten);
			bPlayedDryFire=true;
		}
		if (bDryUncock)
			BW.bNeedCock=true;
		BW.bNeedReload = BW.MayNeedReload(ThisModeNum, 0);

		BW.EmptyFire(ThisModeNum);
		return false;		// Is there ammo in weapon's mag
	}
	else if (BW.bNeedReload)
	{
		log("Needs reload - won't fire");
		return false;
		
	}
	else if (BW.bNeedCock)
	{
		log("Needs to cock gun");
		return false;		// Is gun cocked
	}
    return true;
}*/

simulated function bool CheckReloading()
{
	if (BW.ReloadState == RS_Cocking && !bIgnoreCocking)
	{
		//log("cocking problem");
		return false;
	}
	if ((BW.ReloadState != RS_None || BW.bServerReloading) && !bIgnoreReload)
	{
		//log("Reload state: "$BW.ReloadState);
		//log("bServerReloading: "$BW.bServerReloading);
		return false;		// Is weapon busy reloading
	}
	return true;
}
defaultproperties
{
	AmmoRegenTime=0.200000
	ChargeupTime=3.000000
	ChargingSound=Sound'WeaponSounds.BaseFiringSounds.BShield1'
	ShieldSoundVolume=220
	bPawnRapidFireAnim=True
	bWaitForRelease=True
	FireAnim="Shield"
	FireRate=0.700000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_A800Cells'
	AmmoPerFire=0
	BotRefireRate=0.300000
}
