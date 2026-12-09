// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=3aeb9865f002
//=============================================================================
// XMK5DartPoisoner.
//
// Actor attached to players to cause gradual poison damage.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class SSCPoisoner extends Actor
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Sounds.uax
var   Actor				Victim;			// The poor guy being poisoned
var() class<DamageType>	DamageType;		// DamageType done to player
var() int				Damage;			// Damage done every 0.5 seconds
var() float				PoisonTime;		// How long does it last
var Controller	InstigatorController;

function Reset()
{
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
		Destroy();
	if (FRand()>=0.5)
		Victim.PlaySound(Sound'BWBP_SkrithWar_Sounds.SSCBowelDisruptor.FartSoundA',SLOT_None,1000,,500);
	else if (FRand()<=0.45)
		Victim.PlaySound(Sound'BWBP_SkrithWar_Sounds.SSCBowelDisruptor.FartSoundB',SLOT_None,1000,,500);
	else
		Victim.PlaySound(Sound'BWBP_SkrithWar_Sounds.SSCBowelDisruptor.FartSoundC',SLOT_None,1000,,500);
	if (Victim != None && Level.NetMode != NM_Client && PoisonTime > 1)
	{
		if(Instigator == None || Instigator.Controller == None)
			Victim.SetDelayedDamageInstigatorController( InstigatorController );
		class'BallisticDamageType'.static.GenericHurt(Victim, Max(1,Damage * (PoisonTime/Default.PoisonTime)), Instigator, Location, vect(0,0,0), DamageType);
		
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
	DamageType=Class'BWBP_SWC_Pro.DTSSCPoison'
	Damage=18
	PoisonTime=8.000000
	bHidden=True
	bOnlyRelevantToOwner=True
	bReplicateMovement=False
	bSkipActorPropertyReplication=True
	RemoteRole=ROLE_SimulatedProxy
	bHardAttach=True
}
