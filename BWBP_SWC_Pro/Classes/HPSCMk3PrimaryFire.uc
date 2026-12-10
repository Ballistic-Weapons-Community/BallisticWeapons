// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=608ef51575cf
//=============================================================================
// HVCMk9PrimaryFire.
//
// A short range, low damage instant fire that uses s special way of detecting
// enemies. Instead of traces, this finds all colliding, damageable actors
// that withing a certain radius, visible and inside a limited field infront
// of the instigator.
// Applies kick in a way that forces enemies towards a point where the player
// is aiming. This allows all kinds of techniques and gives this weapon its
// true power.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class HPSCMk3PrimaryFire extends BallisticFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
var() sound		FireSoundLoop;
var() sound		FireSound2;
var   bool		bIsZapping;
var() int		Damage;

var   bool	bPendingOwnerZap;
var   float	PendingZapDamage;


struct ZappedTarget
{
	var() Pawn	Vic;
	var() float	Zaps;
};
var array<ZappedTarget> OldTargets;

struct ZapLure
{
	var() vector Loc;
	var() float Zaps;
};
var array<ZapLure> OldLures;

function float MaxRange()
{
	return 1200;
}

// ModeDoFire from WeaponFire.uc, but with a few changes
simulated event ModeDoFire()
{
    if (!AllowFire())
        return;

	BW.FireCount++;

    // server
    if (Weapon.Role == ROLE_Authority)
    {
		ConsumedLoad += Load;
		SetTimer(FMin(0.1, FireRate/2), false);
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
		ApplyRecoil();

    // client
    if (Instigator.IsLocallyControlled())
    {
        ShakeView();
        PlayFiring();
        FlashMuzzleFlash();
        StartMuzzleSmoke();
    }
    else // server
        ServerPlayFiring();

	NextFireTime += FireRate;
	NextFireTime = FMax(NextFireTime, Level.TimeSeconds);

    Load = AmmoPerFire;
    HoldTime = 0;

    if (Instigator.PendingWeapon != Weapon && Instigator.PendingWeapon != None)
    {
        bIsFiring = false;
        Weapon.PutDown();
    }
}

event Timer()
{
	super.Timer();
	if (bIsZapping && !IsFiring())
		StopLightning();
	if (bPendingOwnerZap)
	{
		bPendingOwnerZap=false;
		class'BallisticDamageType'.static.GenericHurt (Instigator, PendingZapDamage, Instigator, Instigator.Location, vect(0,0,5000), class'DT_HPSCFisher');
	}
}

simulated function vector GetFireSpread()
{
	local float fX;
    local Rotator R;

	fX = frand();
	R.Yaw =   XInaccuracy * sin ((frand()*2-1) * 1.5707963267948966) * sin(fX*1.5707963267948966);
	R.Pitch = YInaccuracy * sin ((frand()*1.5-0.5) * 1.5707963267948966) * cos(fX*1.5707963267948966);

	return Vector(R);
}

function DoFireEffect()
{
	local actor Victims, T;
	local vector Dir, ForceDir, HitLoc, HitNorm, AimDir, Start;
	local Rotator Aim;
	local array<actor>	Targets;
	local float Dist, AmmoFactor, TotalWallZaps, Dmg, TotalPlayerZaps, ZapFactor;
	local class<DamageType> DT;
	local int i;
	local array<int> Lures;
	local array<int> TargIndexes;
	local array<vector> Vecs;

	if (Instigator.PhysicsVolume.bWaterVolume)
	{
		NextFireTime+=2.0;
		AmmoFactor = FMin(1, float(Weapon.AmmoAmount(0))/100.0);
		HPSCMk3LightningGun(Weapon).AddHeat(2.0);
		if (Weapon.AmmoAmount(0) > 5)
			HPSCMk3Attachment(Weapon.ThirdPersonActor).DoWaterDischarge();
		ConsumedLoad = 100;
		ForEach Instigator.PhysicsVolume.TouchingActors(class'Actor', Victims)
		{
			if ( Victims.bCanBeDamaged && !Victims.bStatic )
			{
				Dir = Victims.location - Instigator.location;
				Dist = VSize(Dir);
				Dir = Normal(Dir);
				if (Dist <= 2000)
				{
					if (Victims == Instigator)
					{
						PendingZapDamage = AmmoFactor*250;
						bPendingOwnerZap = true;
						SetTimer(0.2, false);
					}
					else
					{
						class'BallisticDamageType'.static.GenericHurt (Victims, AmmoFactor*250*FMax(0.04, 1-Dist/2000), Instigator, Victims.Location + Dir*-24, Dir * 20000, class'DT_HPSCFisher');
					}
				}
			}
		}
		if (!bPendingOwnerZap)
		{
			PendingZapDamage = AmmoFactor*250;
			bPendingOwnerZap = true;
			SetTimer(0.2, false);
		}
		return;
	}

	HPSCMk3LightningGun(Weapon).AddHeat(0.15);
	bIsZapping=true;

	if (Instigator == None || Weapon == None || Instigator.Health < 1)
		return;

	//Charge self
	if (HPSCMk3LightningGun(Weapon).CurrentWeaponMode == 1)
	{
		//log("In charge self");
		HPSCMk3LightningGun(Weapon).AddHeat(0.075);
		xPawn(Instigator).EnableUDamage(8);//3
		return;
	}
	// The idea is that lightning should lock onto stuff it hits more and ignore other stuff
	// Will not try attacking walls if its already got locked players
	// If it gets a wall lock, it begins to unlock players
	// If no player locks, fire traces to find walls
	// If we have 3 wall locks, don't even try getting new players
	// If we have any wall locks, decrease lock on players
	// Each time a wall is zapped, it becomes even more attractive
	// Red zap will place a reasonable lock on a player or wall

	// Search for valid wall locks
	// Search for valid player locks
	// If ok, search for more players

	// Damage dealt to players must be multiplied by (lock on player divided by amount of lock we have on the walls)
	// Actually zap any players we found
	// Add to zap count of wall hits
	// Add zap count on players. Scaled down by (lock on player divided by amount of lock we have on the walls))

	Start = Instigator.Location + Instigator.EyePosition();
	Aim = GetFireAim(Start);
	AimDir = Vector(Aim);

	// Find old wall hits
	for (i=0;i<OldLures.length;i++)
	{
		if (Weapon.FastTrace(OldLures[i].Loc, Instigator.Location) &&
			Normal(OldLures[i].Loc-Instigator.Location) Dot AimDir > 0.75)
		{
			Dist = VSize(OldLures[i].Loc - Instigator.Location);
			if (Dist < 900)
			{
//				Lure += OldLures[i].Zaps * (VSize(OldLures[i].Loc - Instigator.Location) / 900);
				Lures[Lures.length] = i;
				TotalWallZaps += OldLures[i].Zaps * 2 * (1-Dist/900);
			}
		}
	}
	// Too many wall hits to try getting new targets. Just work on the old ones.
	if (Lures.length > 1)
	{
		for (i=0;i<OldTargets.length;i++)
		{
			if (OldTargets[i].Vic != None && OldTargets[i].Zaps > TotalWallZaps / 4 &&
				!OldTargets[i].Vic.HeadVolume.bWaterVolume &&
				Normal(OldTargets[i].Vic.Location - Instigator.Location) Dot AimDir > 0.75)
			{
				Dist = VSize(OldTargets[i].Vic.Location - Instigator.Location);
				if (Dist > 950)
					continue;
				Targets[Targets.length] = OldTargets[i].Vic;
				TargIndexes[TargIndexes.length] = i;

				TotalPlayerZaps += OldTargets[i].Zaps + OldTargets[i].Zaps * (1-Dist/950);
			}
		}
	}
	else
	{
		// Find all possible victims
		foreach Instigator.VisibleCollidingActors( class 'Actor', Victims, 950, Instigator.Location )
		{
			if ( Victims != Instigator && Victims.Role == ROLE_Authority && !Victims.IsA('FluidSurfaceInfo') && !Victims.bWorldGeometry && Victims.bProjTarget && !Victims.bStatic && Projectile(Victims)==None && /*Victims.bCanBeDamaged &&*/
				(!Victims.PhysicsVolume.bWaterVolume || (Pawn(Victims)!=None && !Pawn(Victims).HeadVolume.bWaterVolume)) )
			{
				Dir = Normal(Victims.Location - Instigator.Location);
				if (Dir Dot AimDir > 0.75)
				{
					Targets[Targets.length] = Victims;
					if (Pawn(Victims) != None)
					{
						for (i=0;i<OldTargets.length;i++)
						{
							if (OldTargets[i].Vic == Victims)
							{
								Dist = VSize(Victims.Location - Instigator.Location);
								TotalPlayerZaps += OldTargets[i].Zaps + OldTargets[i].Zaps * (1-Dist/950);

								TargIndexes[TargIndexes.length] = i;
								break;
							}
						}
						if (i>=OldTargets.length)
						{
							OldTargets.length = OldTargets.length + 1;
							OldTargets[OldTargets.length-1].Vic = Pawn(Victims);
							TargIndexes[TargIndexes.length] = OldTargets.length-1;
						}
					}
					else
					{
						TotalPlayerZaps += 0.8;
						TargIndexes[TargIndexes.length] = -1;
					}
				}
			}
		}
	}
	// No victims, try attacking more walls
	if (/*Targets.length < 1*/ TotalPlayerZaps < 5.0 && Lures.length < 3 && FRand() > 0.65)
	{
		T = Trace(HitLoc, HitNorm, Instigator.Location + (GetFireSpread() >> Aim) * 800, Instigator.Location, true);
		if (T != None && T.bWorldGeometry)
		{
			OldLures.length = OldLures.length + 1;
			OldLures[OldLures.length-1].Loc  = HitLoc;
			OldLures[OldLures.length-1].Zaps = 1.0;
			Lures[Lures.length] = OldLures.length-1;
		}
	}

	TotalWallZaps = 0;
	// zap the walls
	for (i=0;i<Lures.length;i++)
	{
		OldLures[Lures[i]].Zaps += 0.3;
		Vecs[Vecs.length] = OldLures[Lures[i]].Loc;
		TotalWallZaps += OldLures[Lures[i]].Zaps;
	}

	// Zap up our victims
	for (i=0;i<Targets.length;i++)
	{
		Dmg = Damage+Rand(4);
		if (TargIndexes[i] > -1)
		{
			Dist = VSize(Targets[i].Location - Instigator.Location);
			if (TotalWallZaps > 0)
				ZapFactor = FMin(1.0, (OldTargets[TargIndexes[i]].Zaps + OldTargets[TargIndexes[i]].Zaps * (1-Dist/900)) / TotalWallZaps);
			else
				ZapFactor = 1;

			if (Lures.length < 3)
				OldTargets[TargIndexes[i]].Zaps += 0.5 * ZapFactor;
			Dmg *= ZapFactor;
		}

		Dir = Normal(Targets[i].Location - Instigator.Location);

			xPawn(Targets[i]).EnableUDamage(3);
			log("At enableUDamage/double damage");

		if (Dir Dot AimDir > 0.75)
		{
			//ForceDir = (Instigator.Location + AimDir * (650+Rand(100))) - Targets[i].Location;
			ForceDir = vect(0,0,0);
			if (TargIndexes[i] > -1 && OldTargets[TargIndexes[i]].Zaps >= 25)
				DT = class'DT_HPSCBurstLightning';
			else
				DT = class'DT_HPSCLightning';

			if (Instigator.Physics == PHYS_Falling)
				Instigator.Velocity -= Normal(Targets[i].Location - Instigator.Location) * 20 + VRand() * 15;
			else
				Instigator.Velocity -= Normal(Targets[i].Location - Instigator.Location) * 80 + VRand() * 60;

			class'BallisticDamageType'.static.GenericHurt (Targets[i], Dmg, Instigator, Targets[i].Location + Dir*-24, 40000 * FMax(0.1, 1-(VSize(ForceDir)/2000)) * Normal(ForceDir), DT);


			if (Targets[i].RemoteRole == ROLE_None)
			{
				Targets.Remove(i,1);
				TargIndexes.Remove(i,1);
				i--;
			}
		}
	}

	// Send lists to LG for effects
	if (Targets.length > 0 || Lures.length > 0)
		HPSCMk3LightningGun(Weapon).SetTargetZap(Targets, Vecs);
	else
		HPSCMk3LightningGun(Weapon).SetFreeZap();




}

simulated function bool AllowFire()
{
	if (HPSCMk3LightningGun(Weapon).HeatLevel >= 10 || HPSCMk3LightningGun(Weapon).bIsVenting || !super.AllowFire())
	{
		if (bIsZapping)
		{
			Weapon.PlayOwnedSound(HPSCMk3LightningGun(Weapon).OverHeatSound,Slot_None,0.7,,64,1.0,true);
			PlayFireEnd();
		}
		return false;
	}
	return true;
}
function ServerPlayFiring()
{
	if (!IsFiring())
		return;
    if (BW.FireCount < 2)
    {
		if (BallisticFireSound.Sound != None)
			Weapon.PlayOwnedSound(BallisticFireSound.Sound,BallisticFireSound.Slot,BallisticFireSound.Volume,BallisticFireSound.bNoOverride,BallisticFireSound.Radius,BallisticFireSound.Pitch,BallisticFireSound.bAtten);
    }
    else if (BW.FireCount == Max(2, level.TimeDilation * 5.0))
		Weapon.PlayOwnedSound(FireSound2,BallisticFireSound.Slot,BallisticFireSound.Volume,BallisticFireSound.bNoOverride,BallisticFireSound.Radius,BallisticFireSound.Pitch,BallisticFireSound.bAtten);
	if (FireSoundLoop != None)
	{
		Instigator.AmbientSound = FireSoundLoop;
		Instigator.SoundVolume = 255;
	}
}

function PlayFiring()
{
	if (!IsFiring())
		return;
	if (Instigator.PhysicsVolume.bWaterVolume)
	{
		StopLightning();
		super.PlayFireEnd();
        if (Weapon.HasAnim(FireLoopAnim))
            BW.SafeLoopAnim(FireLoopAnim, FireLoopAnimRate, 0.0, ,"FIRE");
		NextFireTime+=2.0;
		return;
	}
    if (FireCount < 1)
    {
    	if (level.DetailMode > DM_Low)
			HPSCMk3LightningGun(Weapon).InitArcs();
        if (Weapon.HasAnim(FireLoopAnim))
            BW.SafeLoopAnim(FireLoopAnim, FireLoopAnimRate, 0.0, ,"FIRE");
		if (BallisticFireSound.Sound != None)
			Weapon.PlayOwnedSound(BallisticFireSound.Sound,BallisticFireSound.Slot,BallisticFireSound.Volume,BallisticFireSound.bNoOverride,BallisticFireSound.Radius,BallisticFireSound.Pitch,BallisticFireSound.bAtten);
    }
    else if (FireCount == Max(1, level.TimeDilation * 5.0))
		Weapon.PlayOwnedSound(FireSound2,BallisticFireSound.Slot,BallisticFireSound.Volume,BallisticFireSound.bNoOverride,BallisticFireSound.Radius,BallisticFireSound.Pitch,BallisticFireSound.bAtten);

    ClientPlayForceFeedback(FireForce);  // jdf
    FireCount++;

	if (level.NetMode == NM_Client)
	{
		bIsZapping=true;
		HPSCMk3LightningGun(Weapon).AddHeat(0.15);
	}

	if (/*Instigator.IsFirstPerson() && */(MuzzleFlash == None || MuzzleFlash.bDeleteMe))
		class'BUtil'.static.InitMuzzleFlash (MuzzleFlash, class'HPSCMk3MuzzleFlash', Weapon.DrawScale*FlashScaleFactor, weapon, FlashBone);

	if (FireSoundLoop != None)
	{
		Instigator.AmbientSound = FireSoundLoop;
		Instigator.SoundVolume = 255;
	}
}

function PlayFireEnd()
{
	if (bIsZapping)
		super.PlayFireEnd();
	StopLightning();
}

function StopFiring()
{
	super.StopFiring();
	StopLightning();
}

function StopLightning()
{
	HPSCMk3LightningGun(Weapon).KillZap();
	bIsZapping=false;
	if (MuzzleFlash != None)
	{	Emitter(MuzzleFlash).Kill();	MuzzleFlash = None;	}
	Instigator.AmbientSound = BW.UsedAmbientSound;
	Instigator.SoundVolume = Weapon.default.SoundVolume;
}

function FlashMuzzleFlash();
defaultproperties
{
	FireSoundLoop=Sound'BW_Core_WeaponSound.LightningGun.LG-FireLoop'
	FireSound2=Sound'BW_Core_WeaponSound.LightningGun.LG-FireStart2'
	XInaccuracy=6000.000000
	YInaccuracy=6000.000000
	FireSpreadMode=FSM_Circle
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.LightningGun.LG-FireStart')
	bPawnRapidFireAnim=True
	FireRate=0.100000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_HPSCCell'
	ShakeRotMag=(X=50.000000,Y=50.000000,Z=50.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=2.000000
	ShakeOffsetMag=(X=1.000000,Y=1.000000,Z=1.000000)
	ShakeOffsetRate=(X=1000.000000,Y=1000.000000,Z=1000.000000)
	ShakeOffsetTime=2.000000
	BotRefireRate=0.990000
}
