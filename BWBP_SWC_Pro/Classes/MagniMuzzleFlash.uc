// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=a4d214ba911d
//-----------------------------------------------------------
//
//-----------------------------------------------------------
class MagniMuzzleFlash extends BallisticEmitter;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
/*simulated event PostBeginPlay()
{
	super.PostBeginPlay();

	if (Level.GetLocalPlayerController().LineOfSightTo(self))
	{
		Emitters[3].ZTest = false;
		Emitters[4].ZTest = false;
	}
	else
	{
		Emitters[3].ZTest = true;
		Emitters[4].ZTest = true;
	}
}*/


simulated event PostBeginPlay()
{
	Super.PostBeginPlay();
	if (!class'BallisticMod'.default.bMuzzleSmoke)	{
		//Emitters[1].Disabled = true;
		Emitters[4].Disabled = true;
	}
	if (WeaponAttachment(Owner) != None)
	{
		//Emitters[2].ZTest = true;
		//Emitters[1].ZTest = true;
		Emitters[4].disabled = true;
	}
}

/*
     Begin Object Class=SpriteEmitter Name=SpriteEmitter0
         FadeOut=True
         FadeIn=True
         RespawnDeadParticles=False
         SpinParticles=True
         UseSizeScale=True
         UseRegularSizeScale=False
         UniformSize=True
         AutomaticInitialSpawning=False
         UseRandomSubdivision=True
         TriggerDisabled=False
         Acceleration=(Z=50.000000)
         ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
         ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
         ColorMultiplierRange=(X=(Min=0.250000,Max=0.250000),Y=(Min=0.250000,Max=0.250000),Z=(Min=0.250000,Max=0.250000))
         Opacity=0.500000
         FadeOutStartTime=0.690000
         FadeInEndTime=0.120000
         CoordinateSystem=PTCS_Relative
         MaxParticles=8
         DetailMode=DM_SuperHigh
         SpinsPerSecondRange=(X=(Max=0.080000))
         StartSpinRange=(X=(Max=1.000000))
         SizeScale(0)=(RelativeSize=0.250000)
         SizeScale(1)=(RelativeTime=0.310000,RelativeSize=0.800000)
         SizeScale(2)=(RelativeTime=1.000000,RelativeSize=1.000000)
         StartSizeRange=(X=(Min=150.000000,Max=300.000000),Y=(Min=150.000000,Max=300.000000),Z=(Min=150.000000,Max=300.000000))
         InitialParticlesPerSecond=5000.000000
         DrawStyle=PTDS_AlphaBlend
         Texture=Texture'BW_Core_WeaponTex.Particles.NewSmoke1e'
         SecondsBeforeInactive=0.000000
         LifetimeRange=(Min=3.000000,Max=3.000000)
         StartVelocityRange=(X=(Max=200.000000),Y=(Min=-500.000000,Max=500.000000),Z=(Min=-15.000000,Max=15.000000))
         VelocityLossRange=(X=(Min=1.000000,Max=1.000000),Y=(Min=1.000000,Max=1.000000),Z=(Min=1.000000,Max=1.000000))
         SpawnOnTriggerRange=(Min=8.000000,Max=10.000000)
         SpawnOnTriggerPPS=5.000000
     End Object
     Emitters(0)=SpriteEmitter'BWBP_SWC_Pro.MagniMuzzleFlash.SpriteEmitter0'
*/

/*
     Begin Object Class=MeshEmitter Name=MeshEmitter1
         StaticMesh=StaticMesh'BW_Core_WeaponStatic.G5.BazookaMuzzleFlash'
         UseMeshBlendMode=False
         RenderTwoSided=True
         UseParticleColor=True
         FadeOut=True
         RespawnDeadParticles=False
         UseSizeScale=True
         UseRegularSizeScale=False
         AutomaticInitialSpawning=False
         TriggerDisabled=False
         ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
         ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
         FadeOutStartTime=0.046000
         CoordinateSystem=PTCS_Relative
         MaxParticles=1
         StartLocationOffset=(X=50.000000,Y=32.000000)
         SizeScale(0)=(RelativeSize=1.000000)
         SizeScale(1)=(RelativeTime=1.000000,RelativeSize=1.200000)
         StartSizeRange=(X=(Min=3.000000,Max=3.000000),Y=(Min=1.500000,Max=1.500000),Z=(Min=1.500000,Max=1.500000))
         InitialParticlesPerSecond=10000.000000
         SecondsBeforeInactive=0.000000
         LifetimeRange=(Min=0.200000,Max=0.200000)
         //StartVelocityRange=(X=(Min=80.000000,Max=80.000000))
         SpawnOnTriggerRange=(Min=1.000000,Max=1.000000)
         SpawnOnTriggerPPS=500000.000000
     End Object
     Emitters(1)=MeshEmitter'BWBP_SWC_Pro.MagniMuzzleFlash.MeshEmitter1'
*/
defaultproperties
{
	Begin Object Class=SpriteEmitter Name=SpriteEmitter1
		FadeOut=True
		RespawnDeadParticles=False
		ZTest=False
		UniformSize=True
		AutomaticInitialSpawning=False
		TriggerDisabled=False
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(Y=(Min=0.600000,Max=0.600000),Z=(Min=0.250000,Max=0.250000))
		FadeOutStartTime=0.040000
		CoordinateSystem=PTCS_Relative
		MaxParticles=1
		DetailMode=DM_High
		StartSizeRange=(X=(Min=120.000000,Max=120.000000),Y=(Min=120.000000,Max=120.000000),Z=(Min=120.000000,Max=120.000000))
		InitialParticlesPerSecond=10000.000000
		Texture=Texture'BW_Core_WeaponTex.Particles.FlareB2'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.200000,Max=0.200000)
		SpawnOnTriggerRange=(Min=8.000000,Max=10.000000)
		SpawnOnTriggerPPS=500000.000000
	End Object
	Emitters(0)=SpriteEmitter'BWBP_SWC_Pro.MagniMuzzleFlash.SpriteEmitter1'
	Begin Object Class=MeshEmitter Name=MeshEmitter0
		StaticMesh=StaticMesh'BW_Core_WeaponStatic.G5.BazookaMuzzleFlash'
		UseMeshBlendMode=False
		RenderTwoSided=True
		UseParticleColor=True
		FadeOut=True
		RespawnDeadParticles=False
		UseSizeScale=True
		UseRegularSizeScale=False
		AutomaticInitialSpawning=False
		TriggerDisabled=False
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		FadeOutStartTime=0.072000
		CoordinateSystem=PTCS_Relative
		MaxParticles=1
		SizeScale(0)=(RelativeSize=1.000000)
		SizeScale(1)=(RelativeTime=1.000000,RelativeSize=1.200000)
		StartSizeRange=(X=(Min=3.000000,Max=3.000000),Y=(Min=1.500000,Max=1.500000),Z=(Min=1.500000,Max=1.500000))
		InitialParticlesPerSecond=10000.000000
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.200000,Max=0.200000)
		SpawnOnTriggerRange=(Min=1.000000,Max=1.000000)
		SpawnOnTriggerPPS=500000.000000
		StartVelocityRange=(X=(Min=80.000000,Max=80.000000))
	End Object
	Emitters(1)=MeshEmitter'BWBP_SWC_Pro.MagniMuzzleFlash.MeshEmitter0'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter2
		FadeOut=True
		RespawnDeadParticles=False
		ZTest=False
		UniformSize=True
		AutomaticInitialSpawning=False
		UseRandomSubdivision=True
		TriggerDisabled=False
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(Y=(Min=0.600000,Max=0.600000),Z=(Min=0.250000,Max=0.250000))
		FadeOutStartTime=0.040000
		CoordinateSystem=PTCS_Relative
		MaxParticles=1
		DetailMode=DM_High
		StartSizeRange=(X=(Min=120.000000,Max=120.000000),Y=(Min=120.000000,Max=120.000000),Z=(Min=120.000000,Max=120.000000))
		InitialParticlesPerSecond=10000.000000
		Texture=Texture'BW_Core_WeaponTex.Particles.FlareB2'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.200000,Max=0.200000)
		SpawnOnTriggerRange=(Min=16.000000,Max=20.000000)
		SpawnOnTriggerPPS=50000.000000
	End Object
	Emitters(2)=SpriteEmitter'BWBP_SWC_Pro.MagniMuzzleFlash.SpriteEmitter2'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter37
		FadeOut=True
		FadeIn=True
		RespawnDeadParticles=False
		SpinParticles=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		AutomaticInitialSpawning=False
		UseRandomSubdivision=True
		TriggerDisabled=False
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		Opacity=0.560000
		FadeOutStartTime=0.540000
		FadeInEndTime=0.240000
		MaxParticles=35
		SpinsPerSecondRange=(X=(Max=0.100000))
		StartSpinRange=(X=(Max=1.000000))
		SizeScale(0)=(RelativeSize=1.000000)
		SizeScale(1)=(RelativeTime=0.620000,RelativeSize=2.000000)
		SizeScale(2)=(RelativeTime=1.000000,RelativeSize=4.000000)
		StartSizeRange=(X=(Min=6.000000,Max=8.000000),Y=(Min=6.000000,Max=8.000000),Z=(Min=6.000000,Max=8.000000))
		DrawStyle=PTDS_AlphaBlend
		Texture=Texture'BW_Core_WeaponTex.Particles.SmokeWisp-Alpha'
		TextureUSubdivisions=4
		TextureVSubdivisions=2
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=2.000000,Max=2.000000)
		SpawnOnTriggerRange=(Min=8.000000,Max=10.000000)
		SpawnOnTriggerPPS=5.000000
		StartVelocityRange=(X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=20.000000,Max=35.000000))
	End Object
	Emitters(3)=SpriteEmitter'BWBP_SWC_Pro.MagniMuzzleFlash.SpriteEmitter37'
	Begin Object Class=TrailEmitter Name=TrailEmitter1
		TrailShadeType=PTTST_PointLife
		TrailLocation=PTTL_FollowEmitter
		MaxPointsPerTrail=150
		MaxTrailTwistAngle=25
		PointLifeTime=2.000000
		FadeOut=True
		RespawnDeadParticles=False
		Disabled=True
		Backup_Disabled=True
		UniformSize=True
		AutomaticInitialSpawning=False
		TriggerDisabled=False
		Opacity=0.600000
		FadeOutStartTime=0.200000
		MaxParticles=20
		StartSizeRange=(X=(Min=4.000000,Max=5.000000),Y=(Min=4.000000,Max=5.000000),Z=(Min=4.000000,Max=5.000000))
		DrawStyle=PTDS_Brighten
		Texture=Texture'BW_Core_WeaponTex.Particles.Smoke3'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=2.000000,Max=2.000000)
		SpawnOnTriggerRange=(Min=2.000000,Max=2.000000)
		SpawnOnTriggerPPS=10.000000
	End Object
	Emitters(4)=TrailEmitter'BWBP_SWC_Pro.MagniMuzzleFlash.TrailEmitter1'
	bNoDelete=False
}
