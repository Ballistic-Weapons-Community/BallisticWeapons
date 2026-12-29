// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=eb841e6ff2e9
//=============================================================================
// E23Projectile_Std.
//
// Normal E23 plasma projectile.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class SARDCamProjectile_Std extends BallisticProjectile;

#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated function ProcessTouch (Actor Other, vector HitLocation)
{
	if (Other == None || Other.IsA('SARDCamera') || (!bCanHitOwner && (Other == Instigator || Other == Owner)))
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
			Wall.TakeDamage( Damage, instigator, Location, MomentumTransfer * Normal(Velocity), MyDamageType);
			if (DamageRadius > 0 && Vehicle(Wall) != None && Vehicle(Wall).Health > 0)
				Vehicle(Wall).DriverRadiusDamage(Damage, DamageRadius, InstigatorController, MyDamageType, MomentumTransfer, Location);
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
defaultproperties
{
	ImpactManager=Class'BallisticProV55.IM_E23Projectile'
	AccelSpeed=60000.000000
	MyRadiusDamageType=Class'BallisticProV55.DTE23Plasma'
	bCanHitOwner=True
	bUsePositionalDamage=True
	DamageTypeHead=Class'BallisticProV55.DTE23PlasmaHead'
	SplashManager=Class'BallisticProV55.IM_ProjWater'
	Speed=50.000000
	MaxSpeed=6000.000000
	Damage=10.000000
	DamageRadius=64.000000
	MomentumTransfer=100.000000
	MyDamageType=Class'BallisticProV55.DTE23Plasma'
	LightType=LT_Steady
	LightEffect=LE_QuadraticNonIncidence
	LightHue=64
	LightSaturation=96
	LightBrightness=192.000000
	LightRadius=6.000000
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.VPR.VPRProjectile'
	bDynamicLight=True
	AmbientSound=Sound'BW_Core_WeaponSound.A73.A73ProjFly'
	LifeSpan=4.000000
	Style=STY_Additive
	SoundVolume=255
	SoundRadius=75.000000
	bFixedRotationDir=True
	RotationRate=(Roll=16384)
}
