// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=b44db569a76a
//=============================================================================
// E23FlashEmitter.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class A666FlashEmitter extends BallisticEmitter;

#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
defaultproperties
{
	Begin Object Class=MeshEmitter Name=MeshEmitter2
		StaticMesh=StaticMesh'BW_Core_WeaponStatic.VPR.VPRMuzzleFlash'
		UseMeshBlendMode=False
		RenderTwoSided=True
		UseParticleColor=True
		UseColorScale=True
		FadeOut=True
		RespawnDeadParticles=False
		SpinParticles=True
		UseSizeScale=True
		UseRegularSizeScale=False
		AutomaticInitialSpawning=False
		TriggerDisabled=False
		ColorScale(0)=(Color=(B=255,A=255))
		ColorScale(1)=(RelativeTime=0.100000,Color=(B=255,A=255))
		ColorScale(2)=(RelativeTime=0.235714,Color=(B=96,A=255))
		ColorScale(3)=(RelativeTime=1.000000,Color=(B=255,A=255))
		ColorMultiplierRange=(X=(Min=0.900000),Z=(Min=0.600000,Max=0.600000))
		FadeOutStartTime=0.056000
		CoordinateSystem=PTCS_Relative
		MaxParticles=1
		StartLocationOffset=(X=-2.000000)
		SpinCCWorCW=(Z=0.000000)
		SizeScale(0)=(RelativeSize=0.500000)
		SizeScale(1)=(RelativeTime=0.250000,RelativeSize=1.000000)
		SizeScale(2)=(RelativeTime=1.000000,RelativeSize=1.400000)
		StartSizeRange=(X=(Min=2.500000,Max=2.500000),Y=(Min=2.500000,Max=2.500000),Z=(Min=2.500000,Max=2.500000))
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.400000,Max=0.400000)
		SpawnOnTriggerRange=(Min=1.000000,Max=1.000000)
		SpawnOnTriggerPPS=500000.000000
	End Object
	Emitters(0)=MeshEmitter'BWBP_SWC_Pro.A666FlashEmitter.MeshEmitter2'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter10
		UseColorScale=True
		FadeOut=True
		RespawnDeadParticles=False
		ZTest=False
		UniformSize=True
		AutomaticInitialSpawning=False
		TriggerDisabled=False
		ColorScale(0)=(Color=(B=255,R=100,A=255))
		ColorScale(1)=(RelativeTime=0.100000,Color=(B=255,A=255))
		ColorScale(2)=(RelativeTime=0.221429,Color=(B=96,R=10,A=255))
		ColorScale(3)=(RelativeTime=1.000000,Color=(B=128,R=128,A=255))
		ColorMultiplierRange=(Z=(Min=0.000000,Max=0.000000))
		Opacity=0.570000
		FadeOutStartTime=0.025000
		CoordinateSystem=PTCS_Relative
		MaxParticles=1
		StartLocationOffset=(X=20.000000)
		Texture=Texture'BW_Core_WeaponTex.Particles.FlareA1'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.400000,Max=0.400000)
		SpawnOnTriggerRange=(Min=1.000000,Max=1.000000)
		SpawnOnTriggerPPS=500000.000000
	End Object
	Emitters(1)=SpriteEmitter'BWBP_SWC_Pro.A666FlashEmitter.SpriteEmitter10'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter1
		UseDirectionAs=PTDU_Normal
		ProjectionNormal=(X=1.000000,Z=0.000000)
		UseColorScale=True
		FadeOut=True
		FadeIn=True
		RespawnDeadParticles=False
		SpinParticles=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		AutomaticInitialSpawning=False
		TriggerDisabled=False
		ColorScale(0)=(Color=(B=255,R=100,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,R=100,A=255))
		ColorMultiplierRange=(Z=(Min=0.750000,Max=0.750000))
		FadeOutStartTime=0.260000
		FadeInEndTime=0.012000
		CoordinateSystem=PTCS_Relative
		MaxParticles=2
		SizeScale(0)=(RelativeSize=0.250000)
		SizeScale(1)=(RelativeTime=0.370000,RelativeSize=1.500000)
		SizeScale(2)=(RelativeTime=1.000000,RelativeSize=1.600000)
		StartSizeRange=(X=(Min=20.000000,Max=25.000000),Y=(Min=20.000000,Max=25.000000),Z=(Min=20.000000,Max=25.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.WaterRing1'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.400000,Max=0.400000)
		SpawnOnTriggerRange=(Min=1.000000,Max=2.000000)
		SpawnOnTriggerPPS=20.000000
		StartVelocityRange=(X=(Min=150.000000,Max=300.000000))
	End Object
	Emitters(2)=SpriteEmitter'BWBP_SWC_Pro.A666FlashEmitter.SpriteEmitter1'
	bNoDelete=False
}
