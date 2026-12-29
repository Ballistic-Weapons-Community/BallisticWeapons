// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=88768e4a5cc2
//=============================================================================
// HVCMk9MuzzleFlash.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class HPSCMk3MuzzleFlash extends BallisticEmitter;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=EpicParticles.utx
simulated event PostBeginPlay()
{
	Super.PostBeginPlay();
	if (WeaponAttachment(Owner) != None)
		Emitters[4].Disabled = true;
}
defaultproperties
{
	Begin Object Class=SpriteEmitter Name=SpriteEmitter0
		UseColorScale=True
		FadeOut=True
		FadeIn=True
		UniformSize=True
		ColorScale(0)=(Color=(B=184,G=35,R=134,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=184,G=35,R=134,A=255))
		Opacity=0.730000
		FadeOutStartTime=0.062500
		FadeInEndTime=0.030000
		CoordinateSystem=PTCS_Relative
		MaxParticles=1
		StartLocationOffset=(X=30.000000)
		StartSizeRange=(X=(Min=140.000000,Max=180.000000),Y=(Min=140.000000,Max=180.000000),Z=(Min=140.000000,Max=180.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.FlareA1'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.080000,Max=0.250000)
	End Object
	Emitters(0)=SpriteEmitter'BWBP_SWC_Pro.HPSCMk3MuzzleFlash.SpriteEmitter0'
	Begin Object Class=BeamEmitter Name=BeamEmitter0
		BeamDistanceRange=(Min=200.000000,Max=500.000000)
		DetermineEndPointBy=PTEP_Distance
		LowFrequencyNoiseRange=(Y=(Min=-40.000000,Max=40.000000),Z=(Min=-40.000000,Max=40.000000))
		HighFrequencyNoiseRange=(Y=(Min=-10.000000,Max=10.000000),Z=(Min=-10.000000,Max=10.000000))
		HighFrequencyPoints=8
		NoiseDeterminesEndPoint=True
		UseBranching=True
		BranchProbability=(Min=0.300000,Max=0.500000)
		BranchEmitter=2
		BranchSpawnAmountRange=(Min=1.000000,Max=1.000000)
		LinkupLifetime=True
		UseColorScale=True
		FadeOut=True
		UseSizeScale=True
		UseRegularSizeScale=False
		ColorScale(0)=(Color=(B=184,G=35,R=134,A=255))
		ColorScale(1)=(RelativeTime=0.428571,Color=(B=184,G=35,R=134,A=255))
		ColorScale(2)=(RelativeTime=1.000000,Color=(B=184,G=35,R=134,A=255))
		FadeOutStartTime=0.040000
		CoordinateSystem=PTCS_Relative
		MaxParticles=4
		DetailMode=DM_High
		StartLocationOffset=(X=10.000000)
		SizeScale(1)=(RelativeTime=0.280000,RelativeSize=1.000000)
		SizeScale(2)=(RelativeTime=1.000000,RelativeSize=1.000000)
		StartSizeRange=(X=(Min=15.000000,Max=20.000000),Y=(Min=15.000000,Max=20.000000),Z=(Min=15.000000,Max=20.000000))
		Texture=Texture'EpicParticles.Beams.HotBolt04aw'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.200000,Max=0.200000)
		StartVelocityRange=(X=(Min=1.500000,Max=2.000000),Y=(Min=-2.000000,Max=2.000000),Z=(Min=-2.000000,Max=2.000000))
	End Object
	Emitters(1)=BeamEmitter'BWBP_SWC_Pro.HPSCMk3MuzzleFlash.BeamEmitter0'
	Begin Object Class=BeamEmitter Name=BeamEmitter1
		BeamDistanceRange=(Min=100.000000,Max=300.000000)
		DetermineEndPointBy=PTEP_Distance
		LowFrequencyNoiseRange=(Y=(Min=-40.000000,Max=40.000000),Z=(Min=-40.000000,Max=40.000000))
		HighFrequencyNoiseRange=(X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Min=-10.000000,Max=10.000000))
		HighFrequencyPoints=7
		NoiseDeterminesEndPoint=True
		UseColorScale=True
		FadeOut=True
		RespawnDeadParticles=False
		UseSizeScale=True
		UseRegularSizeScale=False
		AutomaticInitialSpawning=False
		ColorScale(0)=(Color=(B=184,G=35,R=134,A=255))
		ColorScale(1)=(RelativeTime=0.328571,Color=(B=184,G=35,R=134,A=255))
		ColorScale(2)=(RelativeTime=1.000000,Color=(B=184,G=35,R=134,A=255))
		FadeOutStartTime=0.018000
		CoordinateSystem=PTCS_Relative
		DetailMode=DM_SuperHigh
		StartLocationOffset=(X=10.000000)
		SizeScale(1)=(RelativeTime=0.370000,RelativeSize=1.000000)
		SizeScale(2)=(RelativeTime=1.000000,RelativeSize=1.000000)
		StartSizeRange=(X=(Min=10.000000,Max=10.000000),Y=(Min=10.000000,Max=10.000000),Z=(Min=10.000000,Max=10.000000))
		Texture=Texture'EpicParticles.Beams.HotBolt04aw'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.200000,Max=0.200000)
		StartVelocityRange=(X=(Max=2.000000),Y=(Min=-2.000000,Max=2.000000),Z=(Min=-2.000000,Max=2.000000))
	End Object
	Emitters(2)=BeamEmitter'BWBP_SWC_Pro.HPSCMk3MuzzleFlash.BeamEmitter1'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter3
		UseColorScale=True
		FadeOut=True
		FadeIn=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		ColorScale(0)=(Color=(B=184,G=35,R=134,A=255))
		ColorScale(1)=(RelativeTime=0.732143,Color=(B=184,G=35,R=134,A=255))
		ColorScale(2)=(RelativeTime=1.000000,Color=(B=184,G=35,R=134,A=255))
		FadeOutStartTime=0.700000
		FadeInEndTime=0.200000
		CoordinateSystem=PTCS_Relative
		MaxParticles=7
		DetailMode=DM_High
		StartLocationOffset=(X=-20.000000)
		SizeScale(0)=(RelativeSize=0.500000)
		SizeScale(1)=(RelativeTime=0.680000,RelativeSize=1.000000)
		SizeScale(2)=(RelativeTime=1.000000,RelativeSize=0.500000)
		StartSizeRange=(X=(Min=25.000000,Max=25.000000),Y=(Min=25.000000,Max=25.000000),Z=(Min=25.000000,Max=25.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.AquaFlareA1'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=1.000000,Max=1.000000)
		StartVelocityRange=(X=(Min=60.000000,Max=60.000000))
	End Object
	Emitters(3)=SpriteEmitter'BWBP_SWC_Pro.HPSCMk3MuzzleFlash.SpriteEmitter3'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter4
		UseColorScale=True
		FadeOut=True
		FadeIn=True
		ZTest=False
		UniformSize=True
		AutomaticInitialSpawning=False
		ColorScale(0)=(Color=(B=184,G=35,R=134,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=184,G=35,R=134,A=255))
		ColorMultiplierRange=(X=(Min=0.200000,Max=0.600000),Y=(Min=0.700000))
		Opacity=0.500000
		FadeOutStartTime=0.215000
		FadeInEndTime=0.215000
		CoordinateSystem=PTCS_Relative
		MaxParticles=2
		DetailMode=DM_SuperHigh
		StartLocationOffset=(X=80.000000)
		StartLocationRange=(X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-20.000000,Max=20.000000))
		StartSizeRange=(X=(Min=150.000000,Max=200.000000),Y=(Min=150.000000,Max=200.000000),Z=(Min=150.000000,Max=200.000000))
		InitialParticlesPerSecond=4.000000
		Texture=Texture'BW_Core_WeaponTex.Particles.FlareB2'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.250000,Max=0.500000)
	End Object
	Emitters(4)=SpriteEmitter'BWBP_SWC_Pro.HPSCMk3MuzzleFlash.SpriteEmitter4'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter6
		UseDirectionAs=PTDU_Forward
		UseColorScale=True
		FadeOut=True
		FadeIn=True
		SpinParticles=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		ColorScale(0)=(Color=(B=184,G=35,R=134,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(X=(Min=0.500000),Y=(Min=0.700000,Max=0.800000),Z=(Min=0.700000))
		FadeOutStartTime=0.050000
		FadeInEndTime=0.050000
		CoordinateSystem=PTCS_Relative
		MaxParticles=2
		DetailMode=DM_High
		SpinCCWorCW=(X=1.000000)
		SizeScale(0)=(RelativeSize=0.200000)
		SizeScale(1)=(RelativeTime=1.000000,RelativeSize=1.000000)
		Texture=Texture'BW_Core_WeaponTex.Particles.HotFlareA1'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.400000,Max=1.000000)
		StartVelocityRange=(X=(Min=120.000000,Max=120.000000))
	End Object
	Emitters(5)=SpriteEmitter'BWBP_SWC_Pro.HPSCMk3MuzzleFlash.SpriteEmitter6'
	bNoDelete=False
}
