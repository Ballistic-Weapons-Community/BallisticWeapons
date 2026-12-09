// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=e938da43afe9
//=============================================================================
// FP7FireControl.
//
// This is spawned when a fire grenade explodes. It lights up players, plays
// sounds and effects and spawns all other sub fire stuff...
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class RX22EFireBombFireControl extends FP7FireControl;
/*

replication
{
	unreliable if (Role == ROLE_Authority)
		GroundFireSpots;
}

function Reset()
{
	Destroy();
}

simulated function PostNetBeginPlay()
{
	if (Role < ROLE_Authority)
		Initialize();
}
*/
simulated function Initialize()
{
    local int i;
	local vector Start, End, HitLoc, HitNorm;
	local Actor T;
//	local Pawn A;
	local Actor A;
	local RX22EGroundFire GF;

	// Spawn effects, sounds, etc
    if (ImpactManager != None)
	{
		if (Instigator == None)
			ImpactManager.static.StartSpawn(Location, vect(0,0,1), 0, Level.GetLocalPlayerController()/*.Pawn*/);
		else
			ImpactManager.static.StartSpawn(Location, vect(0,0,1), 0, Instigator);
	}
	// Immolate nearby players
//	foreach VisibleCollidingActors( class 'Pawn', A, DamageRadius, Location )
	foreach VisibleCollidingActors( class 'Actor', A, DamageRadius, Location )
	{
		if (xPawn(A)!=None)
		{
			IgniteActor(A);
		}
		else if (A != None && A.bCanBeDamaged)
		{
			class'BallisticDamageType'.static.Hurt(A, (1.0-(VSize(A.Location - Location)/DamageRadius))*20.0, Instigator, A.Location, Normal(A.Location - Location)*500, class'DTRX22EImmolation');
		}

	}
	if (level.NetMode == NM_Client)
		return;

	// Spawn all the fires to set up an area of destruction
	Start = Location+vect(0,0,8);
	for(i=0;i<20;i++)
	{
		End = Start + VRand()*DamageRadius*0.7;
		T = Trace(HitLoc, HitNorm, End, Start,, vect(6,6,6));
		if (T==None) HitLoc=End;
		GF = Spawn(class'RX22EGroundFire',self,,HitLoc, rot(0,0,0));
		if (GF!=None)
		{
			GF.Velocity = HitLoc - Location;
			GF.Instigator = Instigator;
		    if ( Role == ROLE_Authority && Instigator != None && Instigator.Controller != None )
				GF.InstigatorController = Instigator.Controller;
			// Tell client where to spawn them
			GroundFireSpots[i] = HitLoc;
			if (bheld)
				GF.DamageType = class'DTFP7held';
		}
	}
}

simulated function PostNetReceive()
{
	local int i;
	local RX22EGroundFire F;
	if (level.NetMode != NM_Client)
		return;
	for (i=0;i<ArrayCount(GroundFireSpots);i++)
	{
		if (GroundFireSpots[i] != vect(0,0,0))
		{
			F = Spawn(class'RX22EGroundFire',self,,GroundFireSpots[i], rot(0,0,0));
			if (F != None)
			{
				F.Velocity = GroundFireSpots[i] - Location;
				GroundFireSpots[i] = vect(0,0,0);
			}
		}
	}
}

simulated function IgniteActor(Actor A)
{
	local RX22EFireBombActorBurner PF;

	PF = Spawn(class'RX22EFireBombActorBurner',self, ,A.Location);
	PF.Instigator = Instigator;

    if ( Role == ROLE_Authority && Instigator != None && Instigator.Controller != None )
		PF.InstigatorController = Instigator.Controller;

	PF.Initialize(A);
}
defaultproperties
{
	LifeSpan=5.000000
}
