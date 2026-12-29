// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=9e203fc7b92f
//=============================================================================
// HVCMk9SecondaryFire.
//
// A powerful, short range charges instant hit type fire. Can overcharge and
// and hurt nearby actors as well as instigator is it's held to long.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class HPSCMk3SecondaryFire extends BallisticProInstantFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
var() bool	bDoOverCharge;
var   bool	bPendingOwnerZap;
var   float	PendingZapFactor;

var() Sound	ChargeSound;

var   float	ChargePower;



// Damage and push scale with the charge (BW 2.5 did it in GetDamage, final in BW Pro)
function float ResolveDamageFactors(Actor Other, vector TraceStart, vector HitLocation, int PenetrateCount, int WallCount, int WallPenForce, Vector WaterHitLocation)
{
	KickForce = ChargePower * default.KickForce;
	return super.ResolveDamageFactors(Other, TraceStart, HitLocation, PenetrateCount, WallCount, WallPenForce, WaterHitLocation) * ChargePower;
}

function PlayFiring()
{
	HPSCMk3LightningGun(BW).ResetArcs();

	BW.SafePlayAnim(FireAnim, FireAnimRate, TweenTime, ,"FIRE");
    ClientPlayForceFeedback(FireForce);  // jdf
    FireCount++;

	if (BallisticFireSound.Sound != None)
		Weapon.PlayOwnedSound(BallisticFireSound.Sound,BallisticFireSound.Slot,BallisticFireSound.Volume,BallisticFireSound.bNoOverride,BallisticFireSound.Radius,BallisticFireSound.Pitch,BallisticFireSound.bAtten);
}

simulated event ModeDoFireOld()
{
	local float f;

	
	ChargePower = 20;//new 8/23/16
	f = ChargePower;
	//Weapon.ConsumeAmmo(0,Default.AmmoPerFire);
	//HoldTime = 0;//new
	FirePushbackForce = default.FirePushbackForce * f;
	HPSCMk3LightningGun(BW).AddHeat(5);//4
	Instigator.SoundVolume = Weapon.default.SoundVolume;
	Instigator.SoundPitch = Weapon.default.SoundPitch;
	Instigator.AmbientSound = BW.UsedAmbientSound;
	GotoState('');
	super.ModeDoFire();
	ChargePower=0;
	if (bDoOverCharge)
	{
		NextFireTime += 2.0;
		bDoOverCharge = false;
		bPendingOwnerZap = false;//new
	}
}

// ModeDoFire from WeaponFire.uc, but with a few changes
simulated event ModeDoFire()
{
	local float f;

	f = ChargePower;
	ChargePower = 0.45;//0.375;//5;//new 8/23/16
    if (!AllowFire())
        return;

	FirePushbackForce = default.FirePushbackForce * f;
	HPSCMk3LightningGun(BW).AddHeat(4);//.25
	Instigator.SoundVolume = Weapon.default.SoundVolume;
	Instigator.SoundPitch = Weapon.default.SoundPitch;
	Instigator.AmbientSound = BW.UsedAmbientSound;
	//GotoState('Zap');
    if (bIsJammed)
    {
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
    			return;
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
	Load = AmmoPerFire;//new
	//log("Load/AmmoPerFire is: "$load);
    // server
    if (Weapon.Role == ROLE_Authority)
    {
	Weapon.ConsumeAmmo(ThisModeNum, Load); //newly uncommented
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

	if (bDoOverCharge)
	{
		NextFireTime += 2.0;
		bDoOverCharge = false;
		bPendingOwnerZap = false;//new
		log("pendingownerzap is: "$bPendingOwnerZap);
	}
}

simulated function bool AllowFire()
{
	//log(HPSCMk3LightningGun(BW).AmmoAmount(0));

	//if (HPSCMk3LightningGun(BW).AmmoAmount(0) < AmmoPerFire)
	//	return false;
	//if (ChargePower > 0)
	//	return true;
	
	if ((HPSCMk3LightningGun(BW).HeatLevel >= 10) || HPSCMk3LightningGun(BW).bIsVenting || !super.AllowFire())
		return false;
	return true;
}

simulated event ModeTick(float DT)
{
	super.ModeTick(DT);
	ChargePower=0.5;//new; 1
	if (!bIsFiring)
		return;
	if (Instigator.PhysicsVolume.bWaterVolume)
		HPSCMk3LightningGun(BW).AddHeat(DT*3);
	//else
	//	HPSCMk3LightningGun(BW).AddHeat(DT*0.75);
	Instigator.SoundPitch = 56 + ChargePower*32;
	if (Weapon.Role == Role_Authority && !bDoOverCharge /*&& HoldTime > 8.0*/ && HPSCMk3LightningGun(BW).HeatLevel > 10)
	{
		log("In ModeTick - doovercharge if");
		bDoOverCharge = true;
		HPSCMk3LightningGun(BW).ClientOverCharge();
		Weapon.ServerStopFire(ThisModeNum);
	}
}
event Timer()
{
//	super.Timer();
	if (bPendingOwnerZap)
	{
		log("pending zap: "$bPendingOwnerZap);
		bPendingOwnerZap=false;
		class'BallisticDamageType'.static.GenericHurt (Instigator, PendingZapFactor*180, Instigator, Instigator.Location + vector(Instigator.GetViewRotation()) * Instigator.CollisionRadius, KickForce * PendingZapFactor * vector(Instigator.GetViewRotation()), class'DT_HPSCOverheat');
	}
}

function DoTrace (Vector Start, Rotator Dir)
{
	local actor Victims;
	local vector X;
	local float f;

	if (!bDoOverCharge)
	{
		OldDoTrace(Start, Dir);
		return;
	}
	X = vector(Dir);
	SendFireEffect(level, Start+X*64, -X, 0);
//	f = FMin(1.0,HoldTime/4);
	f = ChargePower;
	foreach Instigator.VisibleCollidingActors( class 'Actor', Victims, 192, Start + X * 64 )
		if(!Victims.IsA('FluidSurfaceInfo') && !Victims.bWorldGeometry && Victims.bCanBeDamaged)
		{
			if (Victims == Instigator)
			{
				PendingZapFactor = f;
				bPendingOwnerZap = true;
				SetTimer(0.15, false);
			}
			else
				class'BallisticDamageType'.static.GenericHurt (Victims, f*180, Instigator, Victims.Location - X * Victims.CollisionRadius, f * KickForce * X, class'DT_HPSCOverheat');
		}
}

function AddTargetZaps(pawn Other)
{
	local int i;
	local HPSCMk3PrimaryFire PF;

	if (Other == None)
		return;
	PF = HPSCMk3PrimaryFire(Weapon.GetFireMode(0));
	if (PF == None)
		return;
	for (i=0;i<PF.OldTargets.length;i++)
	{
		if (PF.OldTargets[i].Vic == Other)
		{
			PF.OldTargets[i].Zaps += ChargePower * 2;
			return;
		}
	}
	PF.OldTargets.length = PF.OldTargets.length + 1;
	PF.OldTargets[PF.OldTargets.length-1].Vic = Other;
	PF.OldTargets[PF.OldTargets.length-1].Zaps = ChargePower * 20;
}

function AddLureZaps(vector V)
{
	local HPSCMk3PrimaryFire PF;

	PF = HPSCMk3PrimaryFire(Weapon.GetFireMode(0));
	if (PF == None)
		return;

	PF.OldLures.length = PF.OldLures.length + 1;
	PF.OldLures[PF.OldLures.length-1].Loc = V;
	PF.OldLures[PF.OldLures.length-1].Zaps = ChargePower * 15;
}

// Do the trace to find out where bullet really goes
function OldDoTrace (Vector InitialStart, Rotator Dir)
{
	local int						PenCount, WallCount;
	local Vector					End, X, HitLocation, HitNormal, Start, WaterHitLoc, LastHitLoc;
	local Material					HitMaterial;
	local float						Dist;
	local Actor						Other, LastOther;
	local bool						bHitWall;

	// Work out the range
	Dist = TraceRange.Min + FRand() * (TraceRange.Max - TraceRange.Min);

	Start = InitialStart;
	X = Normal(Vector(Dir));
	End = Start + X * Dist;
	LastHitLoc = End;
	Weapon.bTraceWater=true;

	while (Dist > 0)		// Loop traces in case we need to go through stuff
	{
		// Do the trace
		Other = Trace (HitLocation, HitNormal, End, Start, true, , HitMaterial);
		Weapon.bTraceWater=false;
		Dist -= VSize(HitLocation - Start);
		if (Level.NetMode == NM_Client && (Other.Role != Role_Authority || Other.bWorldGeometry))
			break;
		if (Other != None)
		{
			// Water
			if ( (FluidSurfaceInfo(Other) != None) || ((PhysicsVolume(Other) != None) && PhysicsVolume(Other).bWaterVolume) )
			{
				SendFireEffect(Other, HitLocation, HitNormal, 9);
				AddLureZaps(HitLocation);
				bHitWall = true;
				break;
			}
			else
				LastHitLoc = HitLocation;
			// Got something interesting
			if (!Other.bWorldGeometry && Other != LastOther)
			{
				OnTraceHit(Other, HitLocation, InitialStart, X, PenCount, WallCount, 0);
				if (Pawn(Other) != None)
					AddTargetZaps(pawn(Other));
				LastOther = Other;
				SendFireEffect(Other, HitLocation, HitNormal, 9);
				bHitWall = true;
				break;
			}
			// Do impact effect
			if (Other.bWorldGeometry || Mover(Other) != None)
			{
				bHitWall = ImpactEffect (HitLocation, HitNormal, HitMaterial, Other, WaterHitLoc);
				AddLureZaps(HitLocation);
				break;
			}
			// Still in the same guy
			if (Other == Instigator || Other == LastOther)
			{
				Start = HitLocation + (X * FMax(32, Other.CollisionRadius * 2));
				End = Start + X * Dist;
				Weapon.bTraceWater=true;
				continue;
			}
			break;
		}
		else
		{
			LastHitLoc = End;
			break;
		}
	}
	// Never hit a wall, so just tell the attachment to spawn muzzle flashes and play anims, etc
	if (!bHitWall)
		NoHitEffect(X, InitialStart, LastHitLoc, WaterHitLoc);
	else
		TargetedHurtRadius(100*ChargePower, 192, class'DT_HPSCLightningBolt', 2000, HitLocation, Other);
}
// Tells the attachment to play fire anims and so on, but without impact effects
function NoHitEffect (Vector Dir, optional vector Start, optional vector HitLocation, optional vector WaterHitLoc)
{
	if (Weapon != None && level.NetMode != NM_Client)
	{
		//SendFireEffect(none, Dir, vect(0,0,0), 0, WaterHitLoc);//was here before 10/1
			if (HitLocation != vect(0,0,0) && HitLocation != WaterHitLoc)
				SendFireEffect(none, HitLocation, vect(0,0,0), 0, WaterHitLoc);
			else
				SendFireEffect(none, Start + Dir * MaxRange(), vect(0,0,0), 0, WaterHitLoc);
	}
}
simulated function TargetedHurtRadius( float DamageAmount, float DamageRadius, class<DamageType> DamageType, float Momentum, vector HitLocation, Optional actor Victim )
{
	local actor Victims;
	local float damageScale, dist;
	local vector dir;

	foreach Instigator.VisibleCollidingActors( class 'Actor', Victims, DamageRadius, HitLocation )
	{
		if( (Victims.Role == ROLE_Authority) && (!Victims.IsA('FluidSurfaceInfo')) && Victims != Victim)
		{
			dir = Victims.Location - HitLocation;
			dist = FMax(1,VSize(dir));
			dir = dir/dist;
			damageScale = 1 - FMax(0,(dist - Victims.CollisionRadius)/DamageRadius);
			class'BallisticDamageType'.static.GenericHurt
			(
				Victims,
				damageScale * DamageAmount,
				Instigator,
				Victims.Location - 0.5 * (Victims.CollisionHeight + Victims.CollisionRadius) * dir,
				(damageScale * Momentum * dir),
				DamageType
			);
		}
	}
}

simulated function SendFireEffect(Actor Other, vector HitLocation, vector HitNormal, int Surf, optional vector WaterHitLoc)
{
	HPSCMk3Attachment(Weapon.ThirdPersonActor).ChargePower = 255*ChargePower;
	HPSCMk3Attachment(BW.ThirdPersonActor).BigZapUpdateHit(Other, HitLocation, HitNormal, Surf);//new - 10/1/16
	super.SendFireEffect(Other, HitLocation, HitNormal, Surf, WaterHitLoc);//was here before 10/1
}

// ========================================================================
// Big Zap State
// ========================================================================
state Zap
{


	function DoDamageNew (Actor Other, vector HitLocation, vector Dir)
	{
		local bool bWasAlive;
		local float		Dmg;
		local Actor Vic;

		Vic = Other;

		log("In dodamagenew");
		ChargePower = 0.5;
		Dmg = GetDamageNew(Other, HitLocation, Dir, Vic);

		if (xPawn(Other) != None && Pawn(Other).Health > 0)
			bWasAlive = true;
		else if (Vehicle(Other) != None && Vehicle(Other).Driver!=None && Vehicle(Other).Driver.Health > 0)
			bWasAlive = true;
		class'BallisticDamageType'.static.GenericHurt (Other, Dmg, Instigator, HitLocation, 50000 * Dir, class'DT_RSNovaOneShotZap');
	}


	function float GetDamageNew (Actor Other, vector HitLocation, vector Dir, out Actor Victim, optional out class<DamageType> DT)
	{
		KickForce = ChargePower * default.KickForce;
		return super.GetDamage (Other, HitLocation, Instigator.Location + Instigator.EyePosition(), Dir, Victim, DT) * ChargePower;
	}

	function DoFireEffect()
	{
    	local Vector StartTrace;
	    local Rotator Aim;

		Aim = GetFireAim(StartTrace);
		Aim = Rotator(GetFireSpread() >> Aim);

		DoTrace(StartTrace, Aim);

		ApplyRecoil();
	}
	function float MaxRange()
	{
		return 2000;
	}
	function DoTrace (Vector InitialStart, Rotator Dir)
	{
		local Vector					End, X, HitLocation, HitNormal, Start, LastHitLoc;
		local Material					HitMaterial;
		local float						Dist;
		local Actor						Other, LastOther;
		local bool						bHitWall;

		// Work out the range
		Dist = MaxRange();

		Start = InitialStart;
		X = Normal(Vector(Dir));
		End = Start + X * Dist;
		LastHitLoc = End;
		Weapon.bTraceWater=true;

		while (Dist > 0)		// Loop traces in case we need to go through stuff
		{
			// Do the trace
			Other = Trace (HitLocation, HitNormal, End, Start, true, , HitMaterial);
			Weapon.bTraceWater=false;
			Dist -= VSize(HitLocation - Start);
			if (Level.NetMode == NM_Client && (Other.Role != Role_Authority || Other.bWorldGeometry))
				break;
			if (Other != None)
			{
				// Water
				if ( (FluidSurfaceInfo(Other) != None) || ((PhysicsVolume(Other) != None) && PhysicsVolume(Other).bWaterVolume) )
				{
					bHitWall = ImpactEffect (HitLocation, HitNormal, HitMaterial, Other);
					break;
				}
				LastHitLoc = HitLocation;
				// Got something interesting
				if (!Other.bWorldGeometry && Other != LastOther)
				{
					log("Before dodamagenew is called");
					//Victim = Other;//new
					DoDamageNew (Other, HitLocation, X);
//					class'BallisticDamageType'.static.GenericHurt (Other, 100, Instigator, HitLocation, 50000 * X, class'DT_RSNovaOneShotZap');
//					LastOther = Other;

					if (Vehicle(Other) != None)
						bHitWall = ImpactEffect (HitLocation, HitNormal, HitMaterial, Other);
					else if (Mover(Other) == None)
					{
						bHitWall = true;
						SendFireEffect(Other, HitLocation, HitNormal, HitMaterial.SurfaceType);
						break;
					}
				}
				// Do impact effect
				if (Other.bWorldGeometry || Mover(Other) != None)
				{
					bHitWall = ImpactEffect (HitLocation, HitNormal, HitMaterial, Other);
					break;
				}
/*				// Still in the same guy
				if (Other == Instigator || Other == LastOther)
				{
					Start = HitLocation + (X * FMax(32, Other.CollisionRadius * 2));
					End = Start + X * Dist;
					Weapon.bTraceWater=true;
					continue;
				}
*/				break;
			}
			else
			{
				LastHitLoc = End;
				break;
			}
		}
		// Never hit a wall, so just tell the attachment to spawn muzzle flashes and play anims, etc
		if (!bHitWall)
			NoHitEffect(X, InitialStart, LastHitLoc);
	}

	// Tells the attachment to play fire anims and so on, but without impact effects
	function NoHitEffect (Vector Dir, optional vector Start, optional vector HitLocation, optional vector WaterHitLoc)
	{
		if (Weapon != None && level.NetMode != NM_Client)
		{
			if (HitLocation != vect(0,0,0) && HitLocation != WaterHitLoc)
				SendFireEffect(none, HitLocation, vect(0,0,0), 0, WaterHitLoc);
			else
				SendFireEffect(none, Start + Dir * MaxRange(), vect(0,0,0), 0, WaterHitLoc);
		}
	}

	// Does something to make the effects appear
	simulated function bool ImpactEffect(vector HitLocation, vector HitNormal, Material HitMat, Actor Other, optional vector WaterHitLoc)
	{
		local int Surf;

		if (!Other.bWorldGeometry && Mover(Other) == None && Vehicle(Other) == None || level.NetMode == NM_Client)
			return false;

		if (Vehicle(Other) != None)
			Surf = 3;
		else if (HitMat == None)
			Surf = int(Other.SurfaceType);
		else
			Surf = int(HitMat.SurfaceType);

		// Tell the attachment to spawn effects and so on
		SendFireEffect(Other, HitLocation, HitNormal, Surf, WaterHitLoc);
		if (!bAISilent)
			Instigator.MakeNoise(1.0);
		return true;
	}
	simulated function SendFireEffect(Actor Other, vector HitLocation, vector HitNormal, int Surf, optional vector WaterHitLoc)
	{
		log("SendFireEffect");
		HPSCMk3Attachment(BW.ThirdPersonActor).BigZapUpdateHit(Other, HitLocation, HitNormal, Surf);
	}
}
defaultproperties
{
	ChargeSound=Sound'BW_Core_WeaponSound.LightningGun.LG-Charge'
	TraceRange=(Min=2000.000000,Max=2000.000000)
	Damage=(Min=250.000000,Max=320.000000)
	DamageType=Class'BWBP_SWC_Pro.DT_HPSCLightningBolt'
	DamageTypeHead=Class'BWBP_SWC_Pro.DT_HPSCLightningBolt'
	DamageTypeArm=Class'BWBP_SWC_Pro.DT_HPSCLightningBolt'
	KickForce=80000
	MuzzleFlashClass=Class'BWBP_SWC_Pro.HPSCMk3PurpMuzzleFlash'
	XInaccuracy=2.000000
	YInaccuracy=2.000000
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.LightningGun.LG-SecFire',Volume=0.900000)
	FireAnim="Fire2"
	FireEndAnim=
	TweenTime=0.000000
	FireRate=1.750000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_HPSCCell'
	AmmoPerFire=25
	ShakeRotMag=(X=128.000000,Y=64.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=2.000000
	ShakeOffsetMag=(X=-10.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=2.000000
	BotRefireRate=1.000000
	WarnTargetPct=0.200000
}
