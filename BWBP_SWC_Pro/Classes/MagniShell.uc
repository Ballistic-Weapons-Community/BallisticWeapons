// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=9e5ce249bcf2
//=============================================================================
// DCTVThorTankShell.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class MagniShell extends ONSRocketProjectile;

#exec OBJ LOAD FILE=WeaponSounds.uax
simulated function PostBeginPlay()
{
	if ( Level.NetMode != NM_DedicatedServer)
	{
        SmokeTrailEffect = Spawn(class'MagniShellTrail',self);
//		Corona = Spawn(class'RocketCorona',self);
	}

	Speed += -1000 + Rand(2000);

	Dir = vector(Rotation);
	Velocity = speed * Dir;
	if (PhysicsVolume.bWaterVolume)
	{
		bHitWater = True;
		Velocity=0.6*Velocity;
	}
    if ( Level.bDropDetail )
	{
		bDynamicLight = false;
		LightType = LT_None;
	}
	Super(Projectile).PostBeginPlay();
}
simulated function Explode(vector HitLocation, vector HitNormal)
{
	PlaySound(sound'WeaponSounds.BExplosion3',,5.5*TransientSoundVolume);
    if ( EffectIsRelevant(Location,false) )
    {
    	Spawn(class'MagniShellImpact',,,HitLocation + HitNormal*16, rotator(HitNormal) + rot(-16384,0,0));
		if ( (ExplosionDecal != None) && (Level.NetMode != NM_DedicatedServer) )
			Spawn(ExplosionDecal,self,,Location, rotator(-HitNormal));
    }

	BlowUp(HitLocation);
	Destroy();
}
defaultproperties
{
	Speed=5500.000000
	MaxSpeed=8000.000000
	Damage=100.000000
	DamageRadius=300.000000
	MomentumTransfer=6025.000000
	MyDamageType=Class'BWBP_SWC_Pro.DTMagniShell'
	Physics=PHYS_Falling
	LifeSpan=6.000000
	DrawScale=0.550000
}
