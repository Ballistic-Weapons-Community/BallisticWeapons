// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=d9a8c52faf67
//=============================================================================
// A906Poisoner.
//
// Actor attached to players to cause gradual poison damage.
// Motion blur added here because it wasn't working in the damage type class for some reason.
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class A906Poisoner extends Actor
	placeable;

var   Actor				Victim;			// The poor guy being poisoned
var() class<DamageType>	DamageType;		// DamageType done to player
var() int				Damage;			// Damage done every 0.5 seconds
var() float				PoisonTime;		// How long does it last
var Controller	InstigatorController;

// Motion blur caused by this damage
var() float MinMotionBlurDamage;					// Damage that must be done to start causing motion blur
var() float MotionBlurDamageRange;					// Damage amount beyond MinMotionBlurDamage at which max blur is acheived
var() float MotionBlurFactor;						// Amount of blur to apply. 0 None, 1 Full, >1 Stays full longer  (scaled depending on damage)
var() float MotionBlurTime;							// How long blur is applied (also scaled depending on damage... obviously)

function Reset()
{
	Destroy();
}

function Initialize(Actor V)
{
	if (V == None)
		return;

	Victim = V;
	SetTimer(0.5, true);

	SetBase(Victim);
}

event Timer()
{
	local float ScaleFactor;//new

	if(PoisonTime == -1)
		return;

	PoisonTime-=0.5;

	if(PoisonTime <= 1)
		Destroy();

	if (Victim != None && Level.NetMode != NM_Client && PoisonTime > 1)
	{
		if(Instigator == None || Instigator.Controller == None)
			Victim.SetDelayedDamageInstigatorController( InstigatorController );
		class'BallisticDamageType'.static.GenericHurt(Victim, Max(1,Damage * (PoisonTime/Default.PoisonTime)), Instigator, Location, vect(0,0,0), DamageType);
		
		ScaleFactor = FMin(1.0, (Damage-default.MinMotionBlurDamage)/default.MotionBlurDamageRange);
		class'A906_MotionBlurActor'.static.DoMotionBlur(PlayerController(xPawn(Victim).Controller), default.MotionBlurFactor * ScaleFactor, default.MotionBlurTime * ScaleFactor);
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
	DamageType=Class'BWBP_SWC_Pro.DTA906Poison'
	Damage=4
	PoisonTime=6.000000
	MotionBlurDamageRange=100.000000
	MotionBlurFactor=10.000000
	MotionBlurTime=6.000000
	bHidden=True
	bOnlyRelevantToOwner=True
	bReplicateMovement=False
	bSkipActorPropertyReplication=True
	RemoteRole=ROLE_SimulatedProxy
	bHardAttach=True
}
