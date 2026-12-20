// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=36f2c42f7c87
//=============================================================================
// A52ECloud.
//
// A cloud of gas from the A52E grenade. The controller wil damage the actors this is touching
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class A52ECloud extends T10Cloud//BallisticEmitter
	placeable;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
//var   AvoidMarker		Fear;			// Da phear spauwt...
var   A52ECloudControl	MyControlA;		// The cloud controlling actor
//var   float				Density;		// How thick is this cloud. Adds up when grenade sits in once place for awhile

simulated function PostBeginPlay()
{
	Super(BallisticEmitter).PostBeginPlay();

	MyControlA = A52ECloudControl(Owner);
	if (level.NetMode != NM_Client)
	{
		Fear = Spawn(class'AvoidMarker');
		Fear.SetCollisionSize(200, 200);
	    Fear.StartleBots();
		if (level.netMode == NM_DedicatedServer)
		{
			Emitters[0].Disabled = true;
			Emitters[1].Disabled = true;
		}
	}
}

simulated function Destroyed()
{
	if (MyControlA != None)
		MyControlA.CloudDieB(self);
	if (Fear!=None)
		Fear.Destroy();
	super(BallisticEmitter).Destroyed();
}
/*
     Density=0.5000

*/
defaultproperties
{
	Density=0.500000
	Begin Object Class=SpriteEmitter Name=SpriteEmitter1
		UseColorScale=True
		FadeOut=True
		FadeIn=True
		RespawnDeadParticles=False
		SpinParticles=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		AutomaticInitialSpawning=False
		Acceleration=(Z=20.000000)
		ColorScale(0)=(Color=(G=128,R=255,A=150))
		ColorScale(1)=(RelativeTime=1.000000,Color=(G=128,R=255,A=150))
		Opacity=0.490000
		FadeOutStartTime=1.050000
		FadeInEndTime=1.050000
		CoordinateSystem=PTCS_Relative
		MaxParticles=100
		StartLocationRange=(X=(Min=-96.000000,Max=96.000000),Y=(Min=-32.000000,Max=32.000000),Z=(Min=-32.000000,Max=32.000000))
		SpinsPerSecondRange=(X=(Max=0.010000))
		StartSpinRange=(X=(Max=1.000000))
		SizeScale(0)=(RelativeSize=0.300000)
		SizeScale(1)=(RelativeTime=1.000000,RelativeSize=1.000000)
		StartSizeRange=(X=(Min=150.000000,Max=200.000000),Y=(Min=150.000000,Max=200.000000),Z=(Min=150.000000,Max=200.000000))
		InitialParticlesPerSecond=0.700000
		DrawStyle=PTDS_AlphaBlend
		Texture=Texture'BW_Core_WeaponTex.Effects.Smoke7'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=3.000000,Max=3.000000)
		StartVelocityRange=(X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=-10.000000))
	End Object
	Emitters(0)=SpriteEmitter'BWBP_SWC_Pro.A52ECloud.SpriteEmitter1'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter0
		UseColorScale=True
		FadeOut=True
		FadeIn=True
		RespawnDeadParticles=False
		SpinParticles=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		AutomaticInitialSpawning=False
		ColorScale(0)=(Color=(G=128,R=255,A=150))
		ColorScale(1)=(RelativeTime=1.000000,Color=(G=128,R=255,A=150))
		Opacity=0.580000
		FadeOutStartTime=1.450000
		FadeInEndTime=0.675000
		CoordinateSystem=PTCS_Relative
		MaxParticles=20
		StartLocationRange=(X=(Min=-64.000000,Max=64.000000))
		SpinsPerSecondRange=(X=(Max=0.030000))
		StartSpinRange=(X=(Min=1.000000,Max=1.000000))
		SizeScale(0)=(RelativeSize=0.200000)
		SizeScale(1)=(RelativeTime=1.000000,RelativeSize=1.000000)
		InitialParticlesPerSecond=0.750000
		DrawStyle=PTDS_AlphaBlend
		Texture=Texture'BW_Core_WeaponTex.Particles.Smoke6'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=2.500000,Max=2.500000)
	End Object
	Emitters(1)=SpriteEmitter'BWBP_SWC_Pro.A52ECloud.SpriteEmitter0'
}
