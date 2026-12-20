// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=22813b7635d1
//=============================================================================
// DCTVThorShellTrail.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class MagniShellTrail extends BallisticEmitter;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_Vehicles_Tex.utx
defaultproperties
{
	Begin Object Class=SpriteEmitter Name=SpriteEmitter1
		UseDirectionAs=PTDU_Up
		SpinParticles=True
		AutomaticInitialSpawning=False
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(Y=(Min=0.600000,Max=0.600000),Z=(Min=0.200000,Max=0.200000))
		CoordinateSystem=PTCS_Relative
		MaxParticles=2
		StartLocationOffset=(X=-10.000000)
		StartSizeRange=(X=(Min=17.500000,Max=17.500000),Y=(Min=30.000000,Max=30.000000),Z=(Min=30.000000,Max=30.000000))
		InitialParticlesPerSecond=20.000000
		Texture=Texture'BW_Core_WeaponTex.Particles.DirtSpray'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.100000,Max=0.100000)
		StartVelocityRange=(X=(Min=-1.000000,Max=-1.000000))
	End Object
	Emitters(0)=SpriteEmitter'BWBP_SWC_Pro.MagniShellTrail.SpriteEmitter1'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter2
		UniformSize=True
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(X=(Min=0.500000,Max=0.500000),Y=(Min=0.250000,Max=0.250000),Z=(Min=0.000000,Max=0.000000))
		CoordinateSystem=PTCS_Relative
		MaxParticles=2
		StartLocationOffset=(X=20.000000)
		StartSizeRange=(X=(Min=30.000000,Max=30.000000),Y=(Min=30.000000,Max=30.000000),Z=(Min=30.000000,Max=30.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.HotFlareA1'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.100000,Max=0.100000)
	End Object
	Emitters(1)=SpriteEmitter'BWBP_SWC_Pro.MagniShellTrail.SpriteEmitter2'
	Begin Object Class=TrailEmitter Name=TrailEmitter1
		TrailShadeType=PTTST_PointLife
		TrailLocation=PTTL_FollowEmitter
		MaxPointsPerTrail=150
		DistanceThreshold=80.000000
		UseCrossedSheets=True
		PointLifeTime=0.800000
		AutomaticInitialSpawning=False
		ColorMultiplierRange=(Z=(Min=0.500000,Max=0.500000))
		MaxParticles=1
		StartSizeRange=(X=(Min=15.000000,Max=15.000000))
		InitialParticlesPerSecond=5000.000000
		Texture=Texture'BWBP_Vehicles_Tex.ThorTank.TankTrail'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=1000.000000,Max=1000.000000)
	End Object
	Emitters(2)=TrailEmitter'BWBP_SWC_Pro.MagniShellTrail.TrailEmitter1'
	AutoDestroy=True
	bNoDelete=False
	Physics=PHYS_Trailer
	bHardAttach=True
	bDirectional=True
}
