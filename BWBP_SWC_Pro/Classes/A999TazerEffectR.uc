// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=1fe8810f7b0c
//=============================================================================
// MRS138TazerEffect.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class A999TazerEffectR extends BallisticEmitter;

#exec OBJ LOAD FILE=EpicParticles.utx
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
/*
    Begin Object Class=BeamEmitter Name=BeamEmitter3
         BeamEndPoints(0)=(offset=(Y=(Min=18.000000,Max=18.000000)))
         DetermineEndPointBy=PTEP_Offset
         BeamTextureUScale=0.500000
         HighFrequencyNoiseRange=(X=(Min=-1.000000,Max=1.000000),Z=(Min=-1.000000,Max=1.000000))
         HighFrequencyPoints=4
         FadeOut=True
         ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
         ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
         ColorMultiplierRange=(X=(Min=0.600000,Max=0.800000),Y=(Min=0.800000))
         FadeOutStartTime=0.084000
         CoordinateSystem=PTCS_Relative
         MaxParticles=4
         StartLocationOffset=(X=-16.000000,Y=-20.000000)//Y=-9, X=8
         StartLocationRange=(X=(Min=-2.000000,Max=2.000000))//-2, 2
         StartSizeRange=(X=(Min=1.000000,Max=4.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=1.000000,Max=4.000000))//Y min=1,max=4
         Texture=Texture'EpicParticles.Beams.HotBolt03aw'
         SecondsBeforeInactive=0.000000
         LifetimeRange=(Min=0.100000,Max=0.400000)
     End Object
     Emitters(0)=BeamEmitter'BWBP_SWC_Pro.A999TazerEffectR.BeamEmitter3'

     Begin Object Class=SparkEmitter Name=SparkEmitter2
         LineSegmentsRange=(Min=1.000000,Max=1.000000)
         TimeBetweenSegmentsRange=(Min=0.100000,Max=0.300000)
         FadeOut=True
         Acceleration=(Z=-200.000000)
         ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
         ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
         ColorMultiplierRange=(X=(Min=0.700000,Max=0.800000),Y=(Min=0.800000))
         FadeOutStartTime=0.216000
         CoordinateSystem=PTCS_Relative
         MaxParticles=40
         StartLocationOffset=(X=-5.000000,Y=14.0000)//x=8, Y=0
         StartLocationRange=(Y=(Min=-8.000000,Max=8.000000))
         Texture=Texture'BW_Core_WeaponTex.Particles.FlareB1'
         LifetimeRange=(Min=0.600000,Max=0.600000)
         StartVelocityRange=(X=(Min=80.000000,Max=300.000000),Y=(Min=-80.000000,Max=80.000000),Z=(Min=-200.000000,Max=200.000000))
     End Object
     Emitters(3)=SparkEmitter'BWBP_SWC_Pro.A999TazerEffectR.SparkEmitter2'

     Begin Object Class=SparkEmitter Name=SparkEmitter3
         LineSegmentsRange=(Min=1.000000,Max=1.000000)
         TimeBetweenSegmentsRange=(Min=0.100000,Max=0.300000)
         FadeOut=True
         Acceleration=(Z=-200.000000)
         ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
         ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
         ColorMultiplierRange=(X=(Min=0.700000,Max=0.800000),Y=(Min=0.800000))
         FadeOutStartTime=0.216000
         CoordinateSystem=PTCS_Relative
         MaxParticles=40
         StartLocationOffset=(X=-5.000000,Y=-14.0000)//x=8, Y=0
         StartLocationRange=(Y=(Min=-8.000000,Max=8.000000))
         Texture=Texture'BW_Core_WeaponTex.Particles.FlareB1'
         LifetimeRange=(Min=0.600000,Max=0.600000)
         StartVelocityRange=(X=(Min=80.000000,Max=300.000000),Y=(Min=-80.000000,Max=80.000000),Z=(Min=-200.000000,Max=200.000000))
     End Object
     Emitters(5)=SparkEmitter'BWBP_SWC_Pro.A999TazerEffectR.SparkEmitter3'
*/
defaultproperties
{
	Begin Object Class=SpriteEmitter Name=SpriteEmitter9
		FadeOut=True
		FadeIn=True
		UniformSize=True
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(X=(Min=0.600000,Max=0.800000),Y=(Min=0.800000))
		Opacity=0.300000
		FadeOutStartTime=0.030000
		FadeInEndTime=0.030000
		CoordinateSystem=PTCS_Relative
		MaxParticles=2
		StartLocationOffset=(X=-16.000000)
		StartLocationRange=(X=(Min=-2.000000,Max=2.000000),Y=(Min=-8.000000,Max=8.000000))
		StartSizeRange=(X=(Min=20.000000,Max=60.000000),Y=(Min=20.000000,Max=60.000000),Z=(Min=20.000000,Max=60.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.HotFlareA1'
		LifetimeRange=(Min=0.100000,Max=0.200000)
	End Object
	Emitters(0)=SpriteEmitter'BWBP_SWC_Pro.A999TazerEffectR.SpriteEmitter9'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter10
		FadeOut=True
		FadeIn=True
		UniformSize=True
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(X=(Min=0.600000,Max=0.800000),Z=(Min=0.800000,Max=0.900000))
		Opacity=0.830000
		FadeOutStartTime=0.058000
		FadeInEndTime=0.029000
		CoordinateSystem=PTCS_Relative
		StartLocationOffset=(X=-5.405406,Y=-20.270269,Z=-4.054054)
		StartLocationRange=(X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.500000,Max=1.500000),Z=(Min=-1.500000,Max=1.500000))
		StartSizeRange=(X=(Min=3.000000,Max=4.000000),Y=(Min=3.000000,Max=4.000000),Z=(Min=3.000000,Max=4.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.FlareB1'
		LifetimeRange=(Min=0.100000,Max=0.100000)
		StartVelocityRange=(X=(Min=80.000000,Max=80.000000))
	End Object
	Emitters(1)=SpriteEmitter'BWBP_SWC_Pro.A999TazerEffectR.SpriteEmitter10'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter4
		FadeOut=True
		FadeIn=True
		UniformSize=True
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(X=(Min=0.600000,Max=0.800000),Y=(Min=0.900000,Max=0.900000),Z=(Min=0.800000))
		Opacity=0.830000
		FadeOutStartTime=0.058000
		FadeInEndTime=0.029000
		CoordinateSystem=PTCS_Relative
		StartLocationOffset=(X=-5.405406,Y=13.513514,Z=-4.054054)
		StartLocationRange=(X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.500000,Max=1.500000),Z=(Min=-1.500000,Max=1.500000))
		StartSizeRange=(X=(Min=3.000000,Max=4.000000),Y=(Min=3.000000,Max=4.000000),Z=(Min=3.000000,Max=4.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.FlareB1'
		LifetimeRange=(Min=0.100000,Max=0.100000)
		StartVelocityRange=(X=(Min=80.000000,Max=80.000000))
	End Object
	Emitters(2)=SpriteEmitter'BWBP_SWC_Pro.A999TazerEffectR.SpriteEmitter4'
	AutoDestroy=True
	bHidden=True
	bNoDelete=False
	bHardAttach=True
}
