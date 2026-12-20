// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=7648a4c579a5
//=============================================================================
// M46ProximityMine.
//
// A small proximity grenade/mine that blows up when players approach it.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class M46CProximityMine extends M46ProximityMine;

var   Vector			NetLocation;	// Location replicated when needed
var   Rotator			NetRotation;	// Rotation replicated when needed
var   bool				bStopMoving;	// Replicated to tell simulated bomb to stop moving
var   bool				bDeployed;		// It is stuck on a wall, not thrown
var   bool				bDetonate;		// Flaged for detonation next tick. Sent to net clients when detonated on server
var   M46CGrenadeTrigger	MyUseTriggerC;

replication
{
	reliable if (Role == ROLE_Authority)
		bDeployed, bDetonate;
	unreliable if (Role == ROLE_Authority)
		NetLocation, NetRotation, bStopMoving;
}


simulated function InitProjectile()
{
	super(BallisticProjectile).InitProjectile();
	bDeployed = true;
	if(Role==ROLE_Authority)
	{
		MyUseTriggerC = Spawn(class'M46CGrenadeTrigger',self ,, Location);
		TriggerStartTime = level.TimeSeconds + 3.0;
	}
	if (level.NetMode != NM_DedicatedServer && Instigator != None && level.GetLocalPlayerController().GameReplicationInfo.bTeamGame && Instigator.GetTeamNum() != 255 && level.GetLocalPlayerController().GetTeamNum() != 255 && (Instigator.Controller == None || level.GetLocalPlayerController() != Instigator.Controller) && Instigator.GetTeamNum() == level.GetLocalPlayerController().GetTeamNum())
	{
		TeamLight = Spawn(class'BX5TeamLight',self,,Location, Rotation);
		TeamLight.SetTeamColor(Instigator.GetTeamNum());
		TeamLight.SetBase(self);
	}
}

function TryUse(Pawn User)
{
	local Ammunition Ammo;
	local Weapon newWeapon;
	local int AmmoAmount;

	if (bDetonated)
		return;

	Ammo = Ammunition(User.FindInventoryType(class'Ammo_M46Grenades'));
	if(Ammo == None)
    {
		Ammo = Spawn(class'Ammo_M46Grenades');
		User.AddInventory(Ammo);
   	}
   	AmmoAmount = Ammo.AmmoAmount;
   	Ammo.UseAmmo(9999, true);

    if(User.FindInventoryType(class'M46CAssaultRifle')==None)
    {
        newWeapon = Spawn(class'M46CAssaultRifle',,,User.Location);
        if( newWeapon != None )
        {
            newWeapon.GiveTo(User);
			newWeapon.ConsumeAmmo(0, 9999, true);
        }
    }

	Ammo.AddAmmo(AmmoAmount + 1);
	Ammo.GotoState('');
	Destroy();
}

simulated function SteppedOn (Actor Other)
{
	return;
}

// Do radius damage;
function BlowUp(vector HitLocation)
{
	//if (Role < ROLE_Authority)
	//	return;
	if(DamageRadius > 0)
		TargetedHurtRadius(Damage, DamageRadius, MyRadiusDamageType, MomentumTransfer, HitLocation);

	MakeNoise(1.0);
	Destroy();
}

// Call this to make it go BOOM...
simulated function Detonate()
{
	bDetonate = true;
	SetTimer(0.01+0.1*FRand(), false);
}


simulated event Timer()
{
	//local Rotator R;

	// Was damaged or detonated, now it can blow
	if (bDetonate)
		Explode(Location, vect(0,0,1));
	// Init after Delay
	else if (StartDelay > 0)
	{
		StartDelay = 0;
		bHidden=false;
		InitProjectile();
		return;
	}

}


simulated function Tick(float DT)
{
	//local Actor T;
	//local Vector HitLoc, HitNorm, V;

	super(BallisticProjectile).Tick(DT);

	if (!bDeployed && Role == ROLE_Authority && StartDelay == 0/*(level.netMode == NM_ListenServer || level.NetMode == NM_DedicatedServer)*/)
	{
		if (Location != NetLocation)
			NetLocation = Location;
		else
		{
			bStopMoving = true;
			bDeployed=true;
			SetTimer(2.0, false);
			//LaserDir = Rotation;
		}
		if (Rotation != NetRotation)
			NetRotation = Rotation;
	}

	// It's time to blow
	if (bDetonate && Level.NetMode == NM_Client)
		Explode(Location, vect(0,0,1));

	//if ((bNetLaserOn && Laser==None) || (!bNetLaserOn && Laser!=None))
	//	AdjustLaser();

	//if (!bNetLaserOn || Laser == None)
	//	return;

	
}


//==============================================================
/*
var   bool				bDetonated;		// Been detonated, waiting for net syncronization or something
var   bool				bDetonating;	// Been detonated, waiting for net syncronization or something
var() Sound				DetonateSound;
var   M46GrenadeTrigger	MyUseTrigger;	// The trigger used to start off all the unpleasantness
var   int				Health;			// Distance from his glorious holiness, the source. Wait, thats not what this is...
var   BX5TeamLight		TeamLight;		// A flare emitter to show team mates' mines
var   float				TriggerStartTime;	// Time when trigger will be active

replication
{
	reliable if(Role == ROLE_Authority)
		bDetonated, bDetonating;
}


simulated function Tick(float DT)
{
	//local Actor T;
	//local Vector HitLoc, HitNorm, V;

	super.Tick(DT);



	// It's time to blow
	if (bDetonate && Level.NetMode == NM_Client)
		Explode(Location, vect(0,0,1));



}

simulated event PostNetReceive()
{
	if(bDetonated)
		SetTimer(0.1, false);
	else if(bDetonating)
	{
		PlaySound(DetonateSound,,2.0,,256,,);
		SetTimer(1.0, false);
	}
}
simulated function SteppedOn (Actor Other)
{
	if (Pawn(Other) == None || StartDelay > 0 || bDetonated || bDetonating)
		return;
	if (InstigatorController != None && Pawn(Other).Controller != InstigatorController && InstigatorController.SameTeamAs(Pawn(Other).Controller))
		return;
	if (Vehicle(Other)!=None && VSize(Other.Velocity) < 50)
		return;
	if (Pawn(Other).Health < 1 && VSize(Other.Velocity) < 50)
		return;
	if (level.TimeSeconds < TriggerStartTime || TriggerStartTime == 0)
		return;
	if (vSize(Other.Velocity) == 0)
		return;
	if (VSize(Other.Velocity) <= 170 && ( Pawn(Other).Controller == InstigatorController || Vector(Pawn(Other).GetViewRotation()) Dot Normal(Location - Other.Location) > 0.2 ) ) //FMin(160, Pawn(Other).GroundSpeed * Pawn(Other).CrouchedPct * 1.01)
		return;
	if(Role == ROLE_Authority)
	{
		bDetonating = true;
		PlaySound(DetonateSound,,2.0,,256,,);
		SetTimer(1.0, false);
		bTearOff=true;
	}
}

simulated function InitProjectile()
{
	super.InitProjectile();

	if(Role==ROLE_Authority)
	{
		MyUseTrigger = Spawn(class'M46GrenadeTrigger',self ,, Location);
		TriggerStartTime = level.TimeSeconds + 3.0;
	}
	if (level.NetMode != NM_DedicatedServer && Instigator != None && level.GetLocalPlayerController().GameReplicationInfo.bTeamGame && Instigator.GetTeamNum() != 255 && level.GetLocalPlayerController().GetTeamNum() != 255 && (Instigator.Controller == None || level.GetLocalPlayerController() != Instigator.Controller) && Instigator.GetTeamNum() == level.GetLocalPlayerController().GetTeamNum())
	{
		TeamLight = Spawn(class'BX5TeamLight',self,,Location, Rotation);
		TeamLight.SetTeamColor(Instigator.GetTeamNum());
		TeamLight.SetBase(self);
	}
}

simulated function Destroyed()
{
	if (MyUseTrigger != None)
		MyUseTrigger.Destroy();

	if (TeamLight != None)
		TeamLight.Destroy();
	super.Destroyed();
}




simulated function ProcessTouch (Actor Other, vector HitLocation);
simulated singular function HitWall(vector HitNormal, actor Wall);

// Got hit, explode with a tiny delay
event TakeDamage(int Damage, Pawn EventInstigator, vector HitLocation, vector Momentum, class<DamageType> DamageType)
{
	if (class<BallisticDamageType>(DamageType) != None && !class<BallisticDamageType>(DamageType).default.bDetonatesBombs)
		return;
	if (StartDelay > 0)
		return;
	if (bDetonated)
		return;
	Health-=Damage;
	if (Health > 0)
		return;
	bDetonated = true;

	SetTimer(0.1, false);
}



// Do radius damage;
function BlowUp(vector HitLocation)
{
	if (Role < ROLE_Authority)
		return;
	if(DamageRadius > 0)
		TargetedHurtRadius(Damage, DamageRadius, MyRadiusDamageType, MomentumTransfer, HitLocation);

	MakeNoise(1.0);
}

function bool IsStationary()
{
	return true;
}*/
defaultproperties
{
	MyRadiusDamageType=Class'BWBP_SWC_Pro.DTM46CGrenadeRadius'
	MyDamageType=Class'BWBP_SWC_Pro.DTM46CGrenadeRadius'
}
