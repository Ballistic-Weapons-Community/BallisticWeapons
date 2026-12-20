// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=6b80b3ccc0d6
//=============================================================================
// A73GlowFX.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class A40VentFX extends BallisticEmitter;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
defaultproperties
{
	Begin Object Class=SpriteEmitter Name=SpriteEmitter1
		ProjectionNormal=(Y=-1.000000,Z=0.000000)
		FadeOut=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		Acceleration=(Z=-20.000000)
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(X=(Min=0.000000,Max=0.800000),Y=(Min=0.800000,Max=0.800000),Z=(Min=0.800000,Max=0.800000))
		Opacity=0.500000
		FadeOutStartTime=0.350000
		CoordinateSystem=PTCS_Relative
		StartLocationOffset=(X=-144.000000,Y=-20.000000,Z=-22.000000)
		SpinsPerSecondRange=(X=(Max=0.100000))
		StartSpinRange=(X=(Max=1.000000))
		SizeScale(0)=(RelativeSize=1.000000)
		SizeScale(1)=(RelativeTime=1.000000,RelativeSize=1.000000)
		StartSizeRange=(X=(Min=6.000000,Max=10.000000),Y=(Min=6.000000,Max=10.000000),Z=(Min=6.000000,Max=10.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.HotFlareA1'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=1.000000,Max=1.000000)
		StartVelocityRange=(Y=(Min=-30.000000,Max=-30.000000))
	End Object
	Emitters(0)=SpriteEmitter'BWBP_SWC_Pro.A40VentFX.SpriteEmitter1'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter2
		UseDirectionAs=PTDU_Normal
		ProjectionNormal=(X=-1.000000,Z=0.000000)
		UseColorScale=True
		FadeOut=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		AutomaticInitialSpawning=False
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=0.100000,Color=(B=64,R=64,A=255))
		ColorScale(2)=(RelativeTime=0.146429,Color=(A=255))
		ColorScale(3)=(RelativeTime=1.000000,Color=(A=255))
		ColorMultiplierRange=(X=(Min=0.000000,Max=0.800000),Y=(Min=0.800000,Max=0.800000),Z=(Min=0.800000,Max=0.800000))
		FadeOutStartTime=0.330000
		CoordinateSystem=PTCS_Relative
		MaxParticles=5
		DetailMode=DM_SuperHigh
		StartLocationOffset=(X=-225.000000,Z=7.000000)
		SpinsPerSecondRange=(X=(Max=0.100000))
		StartSpinRange=(X=(Max=1.000000))
		SizeScale(0)=(RelativeSize=1.000000)
		SizeScale(1)=(RelativeTime=0.270000,RelativeSize=2.000000)
		SizeScale(2)=(RelativeTime=1.000000,RelativeSize=2.000000)
		StartSizeRange=(X=(Min=8.000000,Max=8.000000),Y=(Min=8.000000,Max=8.000000),Z=(Min=8.000000,Max=8.000000))
		InitialParticlesPerSecond=20.000000
		Texture=Texture'BW_Core_WeaponTex.Particles.Shockwave'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=3.000000,Max=3.000000)
		StartVelocityRange=(X=(Min=-150.000000,Max=-100.000000))
	End Object
	Emitters(1)=SpriteEmitter'BWBP_SWC_Pro.A40VentFX.SpriteEmitter2'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter3
		ProjectionNormal=(Y=-1.000000,Z=0.000000)
		FadeOut=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		Acceleration=(Z=-20.000000)
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(X=(Min=0.000000,Max=0.800000),Y=(Min=0.800000,Max=0.800000),Z=(Min=0.800000,Max=0.800000))
		Opacity=0.500000
		FadeOutStartTime=0.350000
		CoordinateSystem=PTCS_Relative
		StartLocationOffset=(X=-61.000000,Y=-25.000000,Z=-2.000000)
		SpinsPerSecondRange=(X=(Max=0.100000))
		StartSpinRange=(X=(Max=1.000000))
		SizeScale(0)=(RelativeSize=1.000000)
		SizeScale(1)=(RelativeTime=1.000000,RelativeSize=0.500000)
		StartSizeRange=(X=(Min=4.000000,Max=8.000000),Y=(Min=4.000000,Max=8.000000),Z=(Min=4.000000,Max=8.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.HotFlareA1'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=1.000000,Max=1.000000)
		StartVelocityRange=(Y=(Min=-30.000000,Max=-30.000000))
	End Object
	Emitters(2)=SpriteEmitter'BWBP_SWC_Pro.A40VentFX.SpriteEmitter3'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter6
		ProjectionNormal=(Y=-1.000000,Z=0.000000)
		FadeOut=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		Acceleration=(Z=-20.000000)
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(X=(Min=0.000000,Max=0.800000),Y=(Min=0.800000,Max=0.800000),Z=(Min=0.800000,Max=0.800000))
		Opacity=0.500000
		FadeOutStartTime=0.350000
		CoordinateSystem=PTCS_Relative
		DetailMode=DM_SuperHigh
		StartLocationOffset=(X=-144.000000,Y=20.000000,Z=-22.000000)
		SpinsPerSecondRange=(X=(Max=0.100000))
		StartSpinRange=(X=(Max=1.000000))
		SizeScale(0)=(RelativeSize=1.000000)
		SizeScale(1)=(RelativeTime=1.000000,RelativeSize=1.000000)
		StartSizeRange=(X=(Min=6.000000,Max=10.000000),Y=(Min=6.000000,Max=10.000000),Z=(Min=6.000000,Max=10.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.HotFlareA1'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=1.000000,Max=1.000000)
		StartVelocityRange=(Y=(Min=30.000000,Max=30.000000))
	End Object
	Emitters(3)=SpriteEmitter'BWBP_SWC_Pro.A40VentFX.SpriteEmitter6'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter7
		ProjectionNormal=(Y=-1.000000,Z=0.000000)
		FadeOut=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		Acceleration=(Z=-20.000000)
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(X=(Min=0.000000,Max=0.800000),Y=(Min=0.800000,Max=0.800000),Z=(Min=0.800000,Max=0.800000))
		Opacity=0.500000
		FadeOutStartTime=0.350000
		CoordinateSystem=PTCS_Relative
		DetailMode=DM_SuperHigh
		StartLocationOffset=(X=-61.000000,Y=25.000000,Z=-2.000000)
		SpinsPerSecondRange=(X=(Max=0.100000))
		StartSpinRange=(X=(Max=1.000000))
		SizeScale(0)=(RelativeSize=1.000000)
		SizeScale(1)=(RelativeTime=1.000000,RelativeSize=0.500000)
		StartSizeRange=(X=(Min=4.000000,Max=8.000000),Y=(Min=4.000000,Max=8.000000),Z=(Min=4.000000,Max=8.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.HotFlareA1'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=1.000000,Max=1.000000)
		StartVelocityRange=(Y=(Min=30.000000,Max=30.000000))
	End Object
	Emitters(4)=SpriteEmitter'BWBP_SWC_Pro.A40VentFX.SpriteEmitter7'
	bNoDelete=False
}
