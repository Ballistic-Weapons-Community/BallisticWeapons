// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=ba90586909c9
//=============================================================================
// XMK5DartPoisoner.
//
// Actor attached to players to cause gradual poison damage.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class B14R7SlowEffect extends Actor
	placeable;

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
	SetTimer(1.0, true);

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

	xPawn(Victim).GroundSpeed = xPawn(Victim).GroundSpeed * 0.90;//0.94
	xPawn(Victim).JumpZ = xPawn(Victim).JumpZ * 0.90;//0.94

	if (Victim != None && Level.NetMode != NM_Client && PoisonTime > 1)
	{
		if(Instigator == None || Instigator.Controller == None)
			Victim.SetDelayedDamageInstigatorController( InstigatorController );
		class'BallisticDamageType'.static.GenericHurt(Victim, Max(0,Damage * (PoisonTime/Default.PoisonTime)), Instigator, Location, vect(0,0,0), DamageType);
		//		class'BallisticDamageType'.static.GenericHurt(Victim, Max(1,Damage * (PoisonTime/Default.PoisonTime)), Instigator, Location, vect(0,0,0), DamageType);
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
	DamageType=Class'BWBP_SWC_Pro.DTB14R7Slower'
	PoisonTime=4.000000
	bHidden=True
	bOnlyRelevantToOwner=True
	bReplicateMovement=False
	bSkipActorPropertyReplication=True
	RemoteRole=ROLE_SimulatedProxy
	bHardAttach=True
}
