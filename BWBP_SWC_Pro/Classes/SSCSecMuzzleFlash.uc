// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=ea0ca07f05b1
//=============================================================================
// HVCMk9RedMuzzleFlash.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class SSCSecMuzzleFlash extends BallisticEmitter;

#exec OBJ LOAD FILE=XEffectMat.utx
simulated event PostBeginPlay()
{
	Super.PostBeginPlay();
	if (WeaponAttachment(Owner) != None)
		Emitters[0].ZTest = true;
}
defaultproperties
{
	Begin Object Class=SpriteEmitter Name=SpriteEmitter8
		UseDirectionAs=PTDU_Forward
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
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		FadeOutStartTime=0.050000
		FadeInEndTime=0.050000
		CoordinateSystem=PTCS_Relative
		MaxParticles=4
		DetailMode=DM_SuperHigh
		SpinCCWorCW=(X=1.000000)
		SizeScale(0)=(RelativeSize=0.200000)
		SizeScale(1)=(RelativeTime=1.000000,RelativeSize=1.000000)
		StartSizeRange=(X=(Min=120.000000,Max=120.000000),Y=(Min=120.000000,Max=120.000000),Z=(Min=120.000000,Max=120.000000))
		Texture=Texture'XEffectMat.Shock.Shock_ring_a'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.750000,Max=0.750000)
		SpawnOnTriggerRange=(Min=4.000000,Max=4.000000)
		SpawnOnTriggerPPS=9.000000
		StartVelocityRange=(X=(Min=120.000000,Max=120.000000))
	End Object
	Emitters(0)=SpriteEmitter'BWBP_SWC_Pro.SSCSecMuzzleFlash.SpriteEmitter8'
	bNoDelete=False
}
