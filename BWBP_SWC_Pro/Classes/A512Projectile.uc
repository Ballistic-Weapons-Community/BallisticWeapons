// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=a38767585a78
//=============================================================================
// A500Projectile.
//
// An A500 projectile that corrodes the armor of damaged players.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class A512Projectile extends BallisticProjectile;

var() float FallSpeed;
var() float FallOffDistance;

var vector FallStart;
var float FallOff;
var float FallingSpeed;

var   Rotator			VelocityDir;

simulated event PostBeginPlay()
{
	Super.PostBeginPlay();

	VelocityDir = Rotation;
}

simulated function InitProjectile()
{
	Super.InitProjectile();

	FallStart=Location;
}

simulated event Tick(float DT)
{
	local float Dist;

	Dist = VSize(Location - FallStart);
	FallOff = FMin(1.0,Dist/FallOffDistance);
	FallingSpeed += (FallSpeed*DT)*FallOff;

	Velocity = ((Speed * FMax(0.1,1.0-FallOff)) * Vector(VelocityDir)) + (FMin(512.0,FallingSpeed) * vect(0,0,-1));
	
	SetRotation(Rotator(Velocity));

	Super.Tick(DT);
}

simulated function ProcessTouch (Actor Other, vector HitLocation)
{
	if (Other == None || (!bCanHitOwner && (Other == Instigator || Other == Owner)))
		return;

	if (Role == ROLE_Authority)		// Do damage for direct hits
		DoDamage(Other, HitLocation);

	HitActor = Other;
	PTExplode(HitLocation, Normal(HitLocation - Other.Location));
}

simulated singular function HitWall(vector HitNormal, actor Wall)
{
	local PlayerController PC;

	if ( Role == ROLE_Authority )
	{
		if ( !Wall.bStatic && !Wall.bWorldGeometry )
		{
			if ( Instigator == None || Instigator.Controller == None )
				Wall.SetDelayedDamageInstigatorController( InstigatorController );
			Wall.TakeDamage(Max(3,Damage*(1.0-FallOff)), instigator, Location, MomentumTransfer * Normal(Velocity), MyDamageType);
			if (DamageRadius > 0 && Vehicle(Wall) != None && Vehicle(Wall).Health > 0)
				Vehicle(Wall).DriverRadiusDamage(Max(5,Damage*(1.0-FallOff)), DamageRadius, InstigatorController, MyDamageType, MomentumTransfer, Location);
			HurtWall = Wall;
		}
		MakeNoise(1.0);
	}
	if (Wall != None && Pawn(Wall)!=None)
		PTExplode(Location + ExploWallOut * HitNormal, HitNormal);
	else
		Explode(Location + ExploWallOut * HitNormal, HitNormal);
	if ( (ExplosionDecal != None) && (Level.NetMode != NM_DedicatedServer)  )
	{
		if ( ExplosionDecal.Default.CullDistance != 0 )
		{
			PC = Level.GetLocalPlayerController();
			if ( !PC.BeyondViewDistance(Location, ExplosionDecal.Default.CullDistance) )
				Spawn(ExplosionDecal,self,,Location, rotator(-HitNormal));
			else if ( (Instigator != None) && (PC == Instigator.Controller) && !PC.BeyondViewDistance(Location, 2*ExplosionDecal.Default.CullDistance) )
				Spawn(ExplosionDecal,self,,Location, rotator(-HitNormal));
		}
		else
			Spawn(ExplosionDecal,self,,Location, rotator(-HitNormal));
	}
	HurtWall = None;
}
simulated function PTExplode(vector HitLocation, vector HitNormal)
{
	if (bExploded)
		return;

    if (ImpactManager != None && level.NetMode != NM_DedicatedServer)
		ImpactManager.static.StartSpawn(HitLocation, HitNormal, 1, Level.GetLocalPlayerController()/*.Pawn*/);
	BlowUp(HitLocation);
	bExploded=true;

	if (bTearOnExplode && (Level.NetMode == NM_DedicatedServer || Level.NetMode == NM_ListenServer))
		bTearOff = true;
	if (Level.NetMode == NM_DedicatedServer || Level.NetMode == NM_ListenServer)
		GotoState('NetTrapped');
	else
		Destroy();
}
//     TrailClass=Class'BWBP_SWC_Pro.A512ProjectileTrail'
//     LifeSpan=8.000000
defaultproperties
{
	FallSpeed=512.000000
	FallOffDistance=2000.000000
	ImpactManager=Class'BallisticProV55.IM_A500Projectile'
	TrailClass=Class'BWBP_SWC_Pro.A512ProjectileTrail'
	MyRadiusDamageType=Class'BWBP_SWC_Pro.DTA512Blast'
	bUsePositionalDamage=True
	DamageTypeHead=Class'BWBP_SWC_Pro.DTA512Blast'
	SplashManager=Class'BallisticProV55.IM_ProjWater'
	Speed=6000.000000
	MaxSpeed=6000.000000
	Damage=5.000000
	DamageRadius=56.000000
	MomentumTransfer=100.000000
	MyDamageType=Class'BWBP_SWC_Pro.DTA512Blast'
	LightType=LT_Steady
	LightEffect=LE_QuadraticNonIncidence
	LightHue=54
	LightSaturation=100
	LightBrightness=150.000000
	LightRadius=4.000000
	bDynamicLight=True
	LifeSpan=8.000000
	bFixedRotationDir=True
	RotationRate=(Roll=16384)
}
