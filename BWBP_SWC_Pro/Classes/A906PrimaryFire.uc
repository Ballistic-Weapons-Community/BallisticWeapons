// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=d2f0d94b2803
//=============================================================================
// A909PrimaryFire.
//
// Rapid, two handed jabs with reasonable range. Everything is timed by notifys
// from the anims
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A906PrimaryFire extends A909PrimaryFire;
/*
*/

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

// This is called to DoDamage to an actor found by this fire.
// Adjusts damage based on Range, Penetrates, WallPenetrates, relative velocities and runs Hurt() to do the deed...
function ApplyDamage(Actor Victim, int Damage, Pawn Instigator, vector HitLocation, vector MomentumDir, class<DamageType> DamageType)
{
	local Vector ForceDir;
	local int intDamage;

	super.ApplyDamage(Victim, Damage, Instigator, HitLocation, MomentumDir, DamageType);

	//New - should spawn poison only when the victim takes damage
	intDamage = Damage;
	if (Pawn(Victim).Weapon != None)
		Pawn(Victim).Weapon.AdjustPlayerDamage( intDamage, Instigator, HitLocation, ForceDir, DamageType );

	//log("intdamage is: "$intDamage);
	if (intDamage > 0)
		DoDartEffect(Victim,Instigator);

//	Victim.TakeDamage(Damage, Instigator, HitLocation, KickForce * Dir, DamageType);
}

static function DoDartEffect(Actor Victim, Pawn Instigator)
{
    //local int i;
    //local A906ViewMesser VM;
	local A906Poisoner DP;

	if(Pawn(Victim) == None || Vehicle(Victim) != None || Pawn(Victim).Health <= 0)
		Return;

	/*if (PlayerController(Pawn(Victim).Owner) != None)
	{
		/*for (i=0;i<Pawn(Victim).Owner.Attached.length;i++)
		{
			if (A906ViewMesser(Pawn(Victim).Owner.Attached[i]) != None)
			{
				VM = A906ViewMesser(Pawn(Victim).Owner.Attached[i]);
				break;
			}
		}*/
		/*if (VM == None)
		{
			VM = Victim.Level.Spawn(class'A906ViewMesser', Pawn(Victim).Owner);
			VM.SetBase(Pawn(Victim).Owner);
		}
		VM.SetupTimer();
		VM.AddImpulse(1.0);*/
	}*/
	/*else */if (AIController(Pawn(Victim).Owner) != None)
		class'BC_BotStoopidizer'.static.DoBotStun(AIController(Pawn(Victim).Owner), 2, 12);

	DP = Victim.Level.Spawn(class'A906Poisoner', Pawn(Victim).Owner);

	DP.Instigator = Instigator;

    if(Victim.Role == ROLE_Authority && Instigator != None && Instigator.Controller != None)
		DP.InstigatorController = Instigator.Controller;

	DP.Initialize(Victim);
}
/*
     Damage=(Min=15.000000,Max=30.000000)
     DamageHead=(Min=50.000000,Max=80.000000)
     DamageLimb=(Min=10.000000,Max=15.000000)
*/
defaultproperties
{
	Damage=(Min=5.000000,Max=10.000000)
	DamageType=Class'BWBP_SWC_Pro.DTA906Blades'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTA906Head'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTA906Limb'
}
