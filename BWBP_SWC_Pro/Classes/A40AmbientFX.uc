// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=df9fe7680038
//=============================================================================
// A73GlowFX.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class A40AmbientFX extends BallisticEmitter;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
simulated event PostBeginPlay()
{
	Super.PostBeginPlay();
	if (WeaponAttachment(Owner) == None)
	{
		Emitters[2].Disabled=true;//SpriteEmitter8
		Emitters[3].Disabled=true;//SpriteEmitter9
	}
}
defaultproperties
{
	Begin Object Class=SpriteEmitter Name=SpriteEmitter0
		UseDirectionAs=PTDU_Normal
		ProjectionNormal=(Y=-1.000000,Z=-0.100000)
		FadeIn=True
		SpinParticles=True
		UseRegularSizeScale=False
		UniformSize=True
		UseRandomSubdivision=True
		ColorScale(0)=(Color=(G=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(G=255,A=255))
		ColorMultiplierRange=(X=(Min=0.500000,Max=0.500000),Z=(Min=0.500000,Max=0.500000))
		FadeOutStartTime=0.800000
		FadeInEndTime=0.056000
		CoordinateSystem=PTCS_Relative
		MaxParticles=5
		DetailMode=DM_SuperHigh
		StartLocationOffset=(X=-125.000000,Y=-19.500000,Z=-8.000000)
		StartLocationRange=(Z=(Min=-3.000000,Max=7.000000))
		StartSpinRange=(X=(Min=0.750000,Max=0.750000))
		StartSizeRange=(X=(Min=6.000000,Max=14.000000),Y=(Min=6.000000,Max=14.000000),Z=(Min=6.000000,Max=14.000000))
		InitialParticlesPerSecond=400.000000
		Texture=Texture'BW_Core_WeaponTex.Effects.SparkA1'
		TextureUSubdivisions=2
		TextureVSubdivisions=2
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.800000,Max=0.800000)
		StartVelocityRange=(X=(Min=40.000000,Max=40.000000))
	End Object
	Emitters(0)=SpriteEmitter'BWBP_SWC_Pro.A40AmbientFX.SpriteEmitter0'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter5
		UseDirectionAs=PTDU_Normal
		ProjectionNormal=(Y=-1.000000,Z=-0.400000)
		FadeIn=True
		SpinParticles=True
		UseRegularSizeScale=False
		UniformSize=True
		UseRandomSubdivision=True
		ColorScale(0)=(Color=(G=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(G=255,A=255))
		ColorMultiplierRange=(X=(Min=0.500000,Max=0.500000),Z=(Min=0.500000,Max=0.500000))
		FadeOutStartTime=0.800000
		FadeInEndTime=0.056000
		CoordinateSystem=PTCS_Relative
		MaxParticles=5
		DetailMode=DM_SuperHigh
		StartLocationOffset=(X=-125.000000,Y=-17.000000,Z=-8.000000)
		StartLocationRange=(Z=(Min=-9.000000,Max=-4.000000))
		StartSpinRange=(X=(Min=0.750000,Max=0.750000))
		StartSizeRange=(X=(Min=6.000000,Max=14.000000),Y=(Min=6.000000,Max=14.000000),Z=(Min=6.000000,Max=14.000000))
		InitialParticlesPerSecond=400.000000
		Texture=Texture'BW_Core_WeaponTex.Effects.SparkA1'
		TextureUSubdivisions=2
		TextureVSubdivisions=2
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.800000,Max=0.800000)
		StartVelocityRange=(X=(Min=40.000000,Max=40.000000))
	End Object
	Emitters(1)=SpriteEmitter'BWBP_SWC_Pro.A40AmbientFX.SpriteEmitter5'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter8
		UseDirectionAs=PTDU_Normal
		ProjectionNormal=(Y=1.000000,Z=-0.100000)
		FadeIn=True
		SpinParticles=True
		UseRegularSizeScale=False
		UniformSize=True
		UseRandomSubdivision=True
		ColorScale(0)=(Color=(G=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(G=255,A=255))
		ColorMultiplierRange=(X=(Min=0.500000,Max=0.500000),Z=(Min=0.500000,Max=0.500000))
		FadeOutStartTime=0.800000
		FadeInEndTime=0.056000
		CoordinateSystem=PTCS_Relative
		MaxParticles=5
		DetailMode=DM_SuperHigh
		StartLocationOffset=(X=-125.000000,Y=19.500000,Z=-8.000000)
		StartLocationRange=(Z=(Min=-3.000000,Max=7.000000))
		StartSpinRange=(X=(Min=0.250000,Max=0.250000))
		StartSizeRange=(X=(Min=6.000000,Max=14.000000),Y=(Min=6.000000,Max=14.000000),Z=(Min=6.000000,Max=14.000000))
		InitialParticlesPerSecond=400.000000
		Texture=Texture'BW_Core_WeaponTex.Effects.SparkA1'
		TextureUSubdivisions=2
		TextureVSubdivisions=2
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.800000,Max=0.800000)
		StartVelocityRange=(X=(Min=40.000000,Max=40.000000))
	End Object
	Emitters(2)=SpriteEmitter'BWBP_SWC_Pro.A40AmbientFX.SpriteEmitter8'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter9
		UseDirectionAs=PTDU_Normal
		ProjectionNormal=(Y=1.000000,Z=-0.400000)
		FadeIn=True
		SpinParticles=True
		UseRegularSizeScale=False
		UniformSize=True
		UseRandomSubdivision=True
		ColorScale(0)=(Color=(G=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(G=255,A=255))
		ColorMultiplierRange=(X=(Min=0.500000,Max=0.500000),Z=(Min=0.500000,Max=0.500000))
		FadeOutStartTime=0.800000
		FadeInEndTime=0.056000
		CoordinateSystem=PTCS_Relative
		MaxParticles=5
		DetailMode=DM_SuperHigh
		StartLocationOffset=(X=-125.000000,Y=17.000000,Z=-8.000000)
		StartLocationRange=(Z=(Min=-9.000000,Max=-4.000000))
		StartSpinRange=(X=(Min=0.250000,Max=0.250000))
		StartSizeRange=(X=(Min=6.000000,Max=14.000000),Y=(Min=6.000000,Max=14.000000),Z=(Min=6.000000,Max=14.000000))
		InitialParticlesPerSecond=400.000000
		Texture=Texture'BW_Core_WeaponTex.Effects.SparkA1'
		TextureUSubdivisions=2
		TextureVSubdivisions=2
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.800000,Max=0.800000)
		StartVelocityRange=(X=(Min=40.000000,Max=40.000000))
	End Object
	Emitters(3)=SpriteEmitter'BWBP_SWC_Pro.A40AmbientFX.SpriteEmitter9'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter10
		UseDirectionAs=PTDU_Normal
		ProjectionNormal=(X=-1.000000,Z=0.000000)
		UniformSize=True
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(X=(Min=0.000000,Max=0.000000),Y=(Min=0.300000,Max=0.300000))
		CoordinateSystem=PTCS_Relative
		MaxParticles=1
		DetailMode=DM_SuperHigh
		StartLocationOffset=(X=-198.500000,Z=7.000000)
		StartSizeRange=(X=(Min=33.000000,Max=33.000000),Y=(Min=33.000000,Max=33.000000),Z=(Min=33.000000,Max=33.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.HotFlareA1'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=1.000000,Max=1.000000)
	End Object
	Emitters(4)=SpriteEmitter'BWBP_SWC_Pro.A40AmbientFX.SpriteEmitter10'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter11
		UseDirectionAs=PTDU_Normal
		ProjectionNormal=(X=-1.000000,Z=0.000000)
		UniformSize=True
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(X=(Min=0.000000,Max=0.000000),Y=(Min=0.300000,Max=0.300000))
		CoordinateSystem=PTCS_Relative
		MaxParticles=1
		DetailMode=DM_SuperHigh
		StartLocationOffset=(X=-207.500000,Z=7.000000)
		StartSizeRange=(X=(Min=31.000000,Max=31.000000),Y=(Min=31.000000,Max=31.000000),Z=(Min=31.000000,Max=31.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.HotFlareA1'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=1.000000,Max=1.000000)
	End Object
	Emitters(5)=SpriteEmitter'BWBP_SWC_Pro.A40AmbientFX.SpriteEmitter11'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter12
		UseDirectionAs=PTDU_Normal
		ProjectionNormal=(X=-1.000000,Z=0.000000)
		UniformSize=True
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(X=(Min=0.000000,Max=0.000000),Y=(Min=0.300000,Max=0.300000))
		CoordinateSystem=PTCS_Relative
		MaxParticles=1
		DetailMode=DM_SuperHigh
		StartLocationOffset=(X=-216.000000,Z=7.000000)
		StartSizeRange=(X=(Min=29.000000,Max=29.000000),Y=(Min=29.000000,Max=29.000000),Z=(Min=29.000000,Max=29.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.HotFlareA1'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=1.000000,Max=1.000000)
	End Object
	Emitters(6)=SpriteEmitter'BWBP_SWC_Pro.A40AmbientFX.SpriteEmitter12'
	bNoDelete=False
}
