// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=3147e80b28d9
//=============================================================================
// A52ECloudControl.
//
// An invisible actor responsible for handling a system of A52E gas Clouds. It
// does the damage using the could to find victims and unsures that players
// only get damaged once per cycle even if they are touching multiple CloudsB.
// Handles the spawning of new CloudsB when the grenade has moved enough.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class A52ECloudControl extends T10CloudControl;//Actor;

var   array<A52ECloud>		CloudsB;
var   vector				CloudsBpawnLoc, OldCloudsBpawnLoc;


replication
{
	reliable if (Role == ROLE_Authority)
		CloudsBpawnLoc;
}

function ServeCustomers()
{
	local int i,j,k;
	local array<Actor> Served;
	for(i=0;i<CloudsB.length;i++)
		for(j=0;j<CloudsB[i].Touching.length;j++)
		{
			if (CloudsB[i].Touching[j] == None || Pawn(CloudsB[i].Touching[j]) == None)
				continue;
			for(k=0;k<Served.length;k++)
				if (Served[k] == CloudsB[i].Touching[j])
					break;
			if (k >= Served.length)	{
				class'BallisticDamageType'.static.GenericHurt(CloudsB[i].Touching[j], CloudsB[i].Density*Damage, Instigator, CloudsB[i].Touching[j].Location, vect(0,0,0), DamageType);
				Served[Served.length] = CloudsB[i].Touching[j];	}
		}
}

simulated function Tick(float DT)
{
	local int i;
	if (CloudsB.length > 0 && CloudsB[CloudsB.length-1] != None && CloudsB[CloudsB.length-1].Density < 4.0)
	{
		CloudsB[CloudsB.length-1].Density = FMin(3.0, CloudsB[CloudsB.length-1].Density + DT);
		CloudsB[CloudsB.length-1].Emitters[0].InitialParticlesPerSecond = CloudsB[CloudsB.length-1].Density * 0.7;
	}
	if (LifeSpan < 3 && !bNoMore)
	{
		bNoMore = true;
		for(i=0;i<CloudsB.length;i++)
			if (CloudsB[i] != None)
				CloudsB[i].Kill();
	}
}

function CloudTravel()
{
	if (Owner != None && (CloudsB.length < 1 || CloudsB[CloudsB.length-1]==None || VSize(CloudsB[CloudsB.length-1].Location - Owner.Location) > 192))
	{
		if (CloudsB.length > 0 && CloudsB[CloudsB.length-1]!= None)
			CloudsB[CloudsB.length-1].Terminate(3.0);
		if (!bNoMore)
			ServerSpawnCloud();
	}
}
simulated function CloudDieB(A52ECloud C)
{
	local int i;

	for(i=0;i<CloudsB.length;i++)
		if (CloudsB[i] == C)	{
			CloudsB.Remove(i,1);
			break;			}
}

simulated function SpawnCloud(vector V)
{
	local A52ECloud C;

	if (Owner != None)
		C = Spawn(class'A52ECloud',self,,V, Rotator(Owner.Velocity));
	else if (CloudsB.length>0 && CloudsB[CloudsB.length-1] != None)
		C = Spawn(class'A52ECloud',self,,V, Rotator(V - CloudsB[CloudsB.length-1].Location));
	else if (Instigator != None)
		C = Spawn(class'A52ECloud',self,,V, Rotator(V - Instigator.Location));
	else
		C = Spawn(class'A52ECloud',self,,V);
	if (C != None)
	{
		CloudsB[CloudsB.length] = C;
		C.Instigator = Instigator;
	}
}

function ServerSpawnCloud ()
{
	local Vector HitLoc,HitNorm;
	local Actor T;

	T = Trace(HitLoc, HitNorm, Owner.Location + vect(0,0,32), Owner.Location, false);
	if (T == None)	HitLoc = Owner.Location + vect(0,0,32);

	CloudsBpawnLoc = HitLoc;
	SpawnCloud(HitLoc);
}

simulated function Destroyed()
{
	local int i;
	for(i=0;i<CloudsB.length;i++)
		if (CloudsB[i] != None)
			CloudsB[i].Kill();
	super(Actor).Destroyed();
}

simulated event PostNetReceive()
{
	if (CloudsBpawnLoc != OldCloudsBpawnLoc)	{	OldCloudsBpawnLoc = CloudsBpawnLoc;
		SpawnCloud(CloudsBpawnLoc);
	}
}
defaultproperties
{
	Damage=8
	DamageType=Class'BWBP_SWC_Pro.DTA52EGas'
}
