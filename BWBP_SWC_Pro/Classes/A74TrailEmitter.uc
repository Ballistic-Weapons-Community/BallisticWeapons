// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=97ec41ef50ee
//=============================================================================
// A73TrailEmitter.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class A74TrailEmitter extends BallisticEmitter;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
defaultproperties
{
	Begin Object Class=SpriteEmitter Name=SpriteEmitter1
		UseColorScale=True
		UniformSize=True
		ColorScale(0)=(Color=(G=160,R=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(G=64,R=255))
		Opacity=0.700000
		FadeOutStartTime=0.200000
		CoordinateSystem=PTCS_Relative
		MaxParticles=1
		DetailMode=DM_High
		StartLocationOffset=(X=100.000000)
		StartSizeRange=(X=(Min=60.000000,Max=80.000000))
		InitialParticlesPerSecond=50000.000000
		Texture=Texture'BW_Core_WeaponTex.Particles.FlareB1'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.150000,Max=0.200000)
	End Object
	Emitters(0)=SpriteEmitter'BWBP_SWC_Pro.A74TrailEmitter.SpriteEmitter1'
	Begin Object Class=TrailEmitter Name=TrailEmitter0
		TrailShadeType=PTTST_Linear
		TrailLocation=PTTL_FollowEmitter
		MaxPointsPerTrail=150
		DistanceThreshold=50.000000
		UseCrossedSheets=True
		PointLifeTime=0.750000
		UseColorScale=True
		AutomaticInitialSpawning=False
		ColorScale(0)=(Color=(B=31,G=255,R=255))
		ColorScale(1)=(Color=(B=31,G=255,R=255))
		ColorMultiplierRange=(X=(Min=0.500000,Max=0.500000),Y=(Min=0.500000,Max=0.500000),Z=(Min=0.500000,Max=0.500000))
		Opacity=0.700000
		MaxParticles=1
		StartSizeRange=(X=(Min=4.000000,Max=5.000000))
		InitialParticlesPerSecond=500000.000000
		Texture=Texture'BW_Core_WeaponTex.Particles.HotFlareA1'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=999999.000000,Max=999999.000000)
	End Object
	Emitters(1)=TrailEmitter'BWBP_SWC_Pro.A74TrailEmitter.TrailEmitter0'
	bNoDelete=False
	Physics=PHYS_Trailer
}
