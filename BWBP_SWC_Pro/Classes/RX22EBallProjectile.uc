// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=8667c3737a89
//=============================================================================
// RSDarkProjectile.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class RX22EBallProjectile extends BallisticProjectile;

#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
var bool					bScaleDone;
var float					ScaleTime;

simulated function PostBeginPlay()
{
	Super.PostBeginPlay();
	ScaleTime = level.TimeSeconds + 0.2;
}

simulated function InitEffects ()
{
	local Vector X,Y,Z;

	bDynamicLight=default.bDynamicLight;
	if (Level.NetMode != NM_DedicatedServer && TrailClass != None && Trail == None)
	{
		GetAxes(Rotation,X,Y,Z);
		Trail = Spawn(TrailClass, self,, Location + X*TrailOffset.X + Y*TrailOffset.Y + Z*TrailOffset.Z, Rotation);
		if (Emitter(Trail) != None)
			class'BallisticEmitter'.static.ScaleEmitter(Emitter(Trail), DrawScale/2);
		if (Trail != None)
			Trail.SetBase (self);
	}
}

// Projectile grows as it comes out the gun...
simulated function Tick(float DT)
{
	local vector DS;

	if (bScaleDone)
		return;

	DS = default.DrawScale3D;
	DS.X = (ScaleTime - level.TimeSeconds) / 0.05;
	if (DS.X >= 1)
	{
		DS.X = 1;
		bScaleDone=true;
	}
	SetDrawScale3D(DS);
}

simulated function DoVehicleDriverRadius(Vehicle Other)
{
	local bool bWasAlive;
	local Pawn D;

	if (Other.Driver != None && Other.Driver.health > 0)
	{
		D = Other.Driver;
		bWasAlive = true;
	}

	Other.DriverRadiusDamage(Damage, DamageRadius, InstigatorController, MyDamageType, MomentumTransfer, Location);

}

simulated singular function HitWall(vector HitNormal, actor Wall)
{
	if ( Role == ROLE_Authority )
	{
		if ( !Wall.bStatic && !Wall.bWorldGeometry )
		{
			if ( Instigator == None || Instigator.Controller == None )
				Wall.SetDelayedDamageInstigatorController( InstigatorController );
			DoDamage(Wall, Location);
//			Wall.TakeDamage( Damage, instigator, Location, MomentumTransfer * Normal(Velocity), MyDamageType);
			if (DamageRadius > 0 && Vehicle(Wall) != None && Vehicle(Wall).Health > 0)
				DoVehicleDriverRadius(Vehicle(Wall));
//				Vehicle(Wall).DriverRadiusDamage(Damage, DamageRadius, InstigatorController, MyDamageType, MomentumTransfer, Location);
			HurtWall = Wall;
		}
		MakeNoise(1.0);
	}
	Explode(Location + ExploWallOut * HitNormal, HitNormal);

	HurtWall = None;
}


// Hit something interesting
simulated function ProcessTouch (Actor Other, vector HitLocation)
{

	if (Other == None || (Other == Owner || Other == Instigator || (RX22ETank(Other) != None && RX22ETank(Other).Owner == Instigator)) || (!bCanHitOwner && (Other == Instigator || Other == Owner)) ||  Projectile(Other)!=None )// ||*/ /*RSDarkFastProjectile(Other)!=None*/)
		return;


	if (Role == ROLE_Authority)		// Do damage for direct hits
	{
		DoDamage(Other, HitLocation);
	}
	if (Pawn(Other) != None && Pawn(Other).Health <= 0)
	{
		PenetrateManager.static.StartSpawn(HitLocation, Other.Location-HitLocation, 2, Level.GetLocalPlayerController(), 4/*HF_NoDecals*/);
	}
	else
	{
		PenetrateManager.static.StartSpawn(HitLocation, Other.Location-HitLocation, 1, Level.GetLocalPlayerController(), 4/*HF_NoDecals*/);
	}
	ImpactManager = None;
	HitActor = Other;
	Explode(HitLocation, vect(0,0,1));
}



simulated function TargetedHurtRadius( float DamageAmount, float DamageRadius, class<DamageType> DamageType, float Momentum, vector HitLocation, Optional actor Victim )
{
	local actor Victims;
	local float damageScale, dist;
	local vector dir;
	local bool bWasAlive;
//	local RSDarkSoul Soul;

	if( bHurtEntry )
		return;

	bHurtEntry = true;
	foreach VisibleCollidingActors( class 'Actor', Victims, DamageRadius, HitLocation )
	{
		// don't let blast damage affect fluid - VisibleCollisingActors doesn't really work for them - jag
		if( (Victims != self) && (Victims.Role == ROLE_Authority) && (!Victims.IsA('FluidSurfaceInfo')) && Victims != Victim && Victims != HurtWall)
		{
			if (xPawn(Victims) != None && Pawn(Victims).Health > 0)
				bWasAlive = true;
			else if (Vehicle(Victims) != None && Vehicle(Victims).Driver!=None && Vehicle(Victims).Driver.Health > 0)
				bWasAlive = true;
			else
				bWasAlive = false;
			dir = Victims.Location - HitLocation;
			dist = FMax(1,VSize(dir));
			dir = dir/dist;
			damageScale = 1 - FMax(0,(dist - Victims.CollisionRadius)/DamageRadius);
			if ( Instigator == None || Instigator.Controller == None )
				Victims.SetDelayedDamageInstigatorController( InstigatorController );
			class'BallisticDamageType'.static.GenericHurt
			(
				Victims,
				damageScale * DamageAmount,
				Instigator,
				Victims.Location - 0.5 * (Victims.CollisionHeight + Victims.CollisionRadius) * dir,
				(damageScale * Momentum * dir),
				DamageType
			);
			//if (bWasAlive && Pawn(Victims).Health <= 0)
			//	class'RSDarkSoul'.static.SpawnSoul(HitLocation, Instigator, Pawn(Victims), self);
/*			{
				Soul = Spawn(class'RSDarkSoul',,, HitLocation);
				if (Soul!=None)
					Soul.Assailant = Instigator;
			}
*/		}
	}
	bHurtEntry = false;
}

state NetTrapped
{
	function BeginState()
	{
		HideProjectile();
		SetTimer(NetTrappedDelay, false);
		DestroyEffects();
	}
}

simulated function DestroyEffects()
{
	if (Trail != None)
	{
		if (Emitter(Trail) != None)
		{
			Emitter(Trail).Kill();
			Emitter(Trail).Emitters[0].Disabled=true;
			Emitter(Trail).Emitters[1].Disabled=true;
			Emitter(Trail).Emitters[2].Disabled=true;
			Emitter(Trail).Emitters[3].Disabled=true;
		}
		else
			Trail.Destroy();
	}
}


// Spawn impact effects, run BlowUp() and then die.
simulated function Explode(vector HitLocation, vector HitNormal)
{
	local int Surf;
	local RX22EFireBombFireControl F;


	if (bExploded)
		return;
	if (ShakeRadius > 0 || MotionBlurRadius > 0)
		ShakeView(HitLocation);
    if (ImpactManager != None && level.NetMode != NM_DedicatedServer)
	{
		if (bCheckHitSurface)
			CheckSurface(HitLocation, HitNormal, Surf);
		if (Instigator == None)
			ImpactManager.static.StartSpawn(HitLocation, HitNormal, Surf, Level.GetLocalPlayerController()/*.Pawn*/);
		else
			ImpactManager.static.StartSpawn(HitLocation, HitNormal, Surf, Instigator);
	}
	BlowUp(HitLocation);
	bExploded=true;
/*	if (Role < ROLE_Authority)
	{
		bHidden=true;
		DestroyEffects();
	}
*/
	if ( Role == ROLE_Authority )
	{
		F = Spawn(class'RX22EFireBombFireControl',self,,HitLocation-HitNormal*2, rot(0,0,0));
		if (F!=None)
		{
			F.Instigator = Instigator;
			F.Initialize();
		}
	}
	if (bTearOnExplode && (Level.NetMode == NM_DedicatedServer || Level.NetMode == NM_ListenServer))
		bTearOff = true;
	if (Level.NetMode == NM_DedicatedServer || Level.NetMode == NM_ListenServer)
		GotoState('NetTrapped');
	else
		Destroy();
}


//     TrailClass=Class'BallisticProV55.RSDark1Trail'
//     AccelSpeed=16000.000000
//     Speed=50.000000
//     MaxSpeed=4000.000000

/*
     Speed=500.000000
     MaxSpeed=4000.000000
     AccelSpeed=20000.000000
*/
defaultproperties
{
	ImpactManager=Class'BWBP_SWC_Pro.IM_RX22EProjectile'
	PenetrateManager=Class'BWBP_SWC_Pro.IM_RX22EProjectile'
	AccelSpeed=20000.000000
	MyRadiusDamageType=Class'BWBP_SWC_Pro.DT_RX22ESlow'
	bTearOnExplode=False
	bUsePositionalDamage=True
	DamageTypeHead=Class'BWBP_SWC_Pro.DT_RX22ESlow'
	SplashManager=Class'BallisticProV55.IM_ProjWater'
	ShakeRadius=384.000000
	ShakeRotMag=(Y=200.000000,Z=128.000000)
	ShakeRotRate=(X=3000.000000,Z=3000.000000)
	ShakeRotTime=2.000000
	ShakeOffsetMag=(Y=15.000000,Z=15.000000)
	ShakeOffsetTime=2.000000
	Speed=500.000000
	MaxSpeed=4000.000000
	bSwitchToZeroCollision=True
	Damage=45.000000
	DamageRadius=192.000000
	MomentumTransfer=80000.000000
	MyDamageType=Class'BWBP_SWC_Pro.DT_RX22ESlow'
	LightType=LT_Steady
	LightEffect=LE_QuadraticNonIncidence
	LightBrightness=160.000000
	LightRadius=12.000000
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.DarkStar.DarkProjBig'
	bDynamicLight=True
	bNetTemporary=False
	bSkipActorPropertyReplication=True
	bOnlyDirtyReplication=True
	AmbientSound=Sound'BW_Core_WeaponSound.NovaStaff.Nova-Fire1FlyBy'
	LifeSpan=4.000000
	DrawScale=2.000000
	DrawScale3D=(X=1.500000)
	Skins(0)=FinalBlend'BWBP_SkrithWar_Tex.RX22EBigProjFB'
	Skins(1)=FinalBlend'BWBP_SkrithWar_Tex.RX22EBigProj2FB'
	SoundVolume=255
	SoundRadius=75.000000
	CollisionRadius=8.000000
	CollisionHeight=8.000000
	bProjTarget=True
	bFixedRotationDir=True
	RotationRate=(Roll=16384)
}
