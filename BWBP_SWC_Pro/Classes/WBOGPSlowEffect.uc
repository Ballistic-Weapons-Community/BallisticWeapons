// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=6c7c7eec9317
//=============================================================================
// XMK5DartPoisoner.
//
// Actor attached to players to cause gradual poison damage.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class WBOGPSlowEffect extends Actor
	placeable;

#exec OBJ LOAD FILE=ONSVehicleSounds-S.uax
var   Actor				Victim;			// The poor guy being poisoned
var() class<DamageType>	DamageType;		// DamageType done to player
var() int				Damage;			// Damage done every 0.5 seconds
var() float				PoisonTime;		// How long does it last
var Controller	InstigatorController;

function Reset()
{
	xPawn(Victim).GroundSpeed = xPawn(Victim).Default.GroundSpeed;
	xPawn(Victim).JumpZ = xPawn(Victim).Default.JumpZ;
	Destroy();
}

function Initialize(Actor V)
{
	if (V == None)
		return;

	Victim = V;
	SetTimer(1.0, true);//1.0

	SetBase(Victim);
}

event Timer()
{
	if(PoisonTime == -1)
		return;

	PoisonTime-=0.5;

	if(PoisonTime <= 1)
	{
		xPawn(Victim).GroundSpeed = xPawn(Victim).Default.GroundSpeed;
		xPawn(Victim).JumpZ = xPawn(Victim).Default.JumpZ;
		//log("In timer");
		Destroy();
		
	}
	log("PoisonTime: "$Poisontime);
	xPawn(Victim).GroundSpeed = xPawn(Victim).GroundSpeed * 0.75;//0.94
	xPawn(Victim).JumpZ = xPawn(Victim).JumpZ * 0.75;//0.94

	if (Victim != None && Level.NetMode != NM_Client && PoisonTime > 1)
	{
		if(Instigator == None || Instigator.Controller == None)
			Victim.SetDelayedDamageInstigatorController( InstigatorController );
		
		if (PoisonTime <= 6.5)
		{
			class'BallisticDamageType'.static.GenericHurt(Victim, Max(0,Damage * (PoisonTime/Default.PoisonTime)), Instigator, Location, vect(0,0,0), DamageType);
			Victim.PlaySound(Sound'ONSVehicleSounds-S.CollisionSounds.BodyHitbyVeh01',,default.TransientSoundVolume,,default.TransientSoundRadius);
		}
		else if (PoisonTime > 6.5)
			class'BallisticDamageType'.static.GenericHurt(Victim, Max(0,0 * (PoisonTime/Default.PoisonTime)), Instigator, Location, vect(0,0,0), DamageType);
		
	}
}

simulated event Tick(float DT)
{
	Super.Tick(DT);

	if (Victim == None || Victim.bDeleteMe)
		Destroy();
	if (Pawn(Victim) != None && Pawn(Victim).Health <= 0)
		Destroy();
	if (level.netMode == NM_DedicatedServer && PoisonTime <= 1)
		Destroy();
	if (PoisonTime == -1)
		return;
	else if (xPawn(Victim) != None && xPawn(Victim).bDeRes)
	{
		xPawn(Victim).GroundSpeed = xPawn(Victim).Default.GroundSpeed;
		xPawn(Victim).JumpZ = xPawn(Victim).Default.JumpZ;
		SetBase(None);
		Destroy();
	}
}
/*
     Damage=8, 6
     PoisonTime=8.000000
*/
defaultproperties
{
	DamageType=Class'BWBP_SWC_Pro.DTWBOGPSlower'
	Damage=10
	PoisonTime=10.000000
	bHidden=True
	bOnlyRelevantToOwner=True
	bReplicateMovement=False
	bSkipActorPropertyReplication=True
	RemoteRole=ROLE_SimulatedProxy
	bHardAttach=True
}
