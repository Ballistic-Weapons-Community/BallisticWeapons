// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=24bfa2a2c82d
//=============================================================================
// A52EThrown.
//
// Gas grenade projectile. Spawns cloud control actor, makes little noises...
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class A52EThrown extends NRP57Thrown;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax

simulated function DestroyEffects()
{
	super.DestroyEffects();
	if (PATrail != None)
		Emitter(PATrail).Kill();
}

simulated event KVelDropBelow()
{
	super.KVelDropBelow();

	if (PATrail != None)
		Emitter(PATrail).Kill();
}

simulated event KImpact(actor other, vector pos, vector impactVel, vector impactNorm)
{
	super.KImpact(other, pos, impactVel, impactNorm);
	if (PATrail!= None && VSize(impactVel) > 200)
		Emitter(PATrail).Kill();
}

simulated function Explode(vector HitLocation, vector HitNormal)
{
	local A52ECloudControl C;
	local vector X,Y,Z;

	if (bExploded)
		return;
	if ( Role == ROLE_Authority )
	{
		C = Spawn(class'A52ECloudControl',self,,HitLocation-HitNormal*2);
		if (C!=None)
		{
			C.Instigator = Instigator;
		}
	}
	if (Level.NetMode != NM_DedicatedServer && TrailClass != None && Trail == None)
	{
		GetAxes(rot(16384,0,0),X,Y,Z);
		X = X >> Rotation;
		Y = Y >> Rotation;
		Z = Z >> Rotation;
		Trail = Spawn( TrailClass, self,, Location + class'BUtil'.static.AlignedOffset(Rotation,TrailOffset), OrthoRotation(X,Y,Z) );
		if (Trail != None)
			Trail.SetBase (self);
		PlaySound(sound'BW_Core_WeaponSound.T10.T10-Ignite',, 0.7,, 128, 1.0, true);
		AmbientSound = Sound'BW_Core_WeaponSound.T10.T10-ToxinLoop';
	}
	bExploded=true;
	LifeSpan = 12;
	SetTimer(10.5,false);
}
simulated function Timer()
{
	super.Timer();
	if (LifeSpan < 3 && Trail != None)
	{
		AmbientSound = None;
		Emitter(Trail).Kill();
		Trail = None;
	}
}

defaultproperties
{

}
