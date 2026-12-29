// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=fb4d51c448ff
//=============================================================================
// TraceEmitter_SSCShockWave.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class TraceEmitter_SSCShockWave extends BCTraceEmitter;

#exec OBJ LOAD FILE=XEffectMat.utx
simulated function Initialize(float Distance, optional float Power)
{
	Emitters[0].LifeTimeRange.Min = Distance / 2000;
	Emitters[0].LifeTimeRange.Max = Distance / 2000;
}
defaultproperties
{
	Begin Object Class=SpriteEmitter Name=SpriteEmitter1
		UseColorScale=True
		FadeOut=True
		RespawnDeadParticles=False
		SpinParticles=True
		UniformSize=True
		AutomaticInitialSpawning=False
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		Opacity=0.530000
		FadeOutStartTime=0.525000
		CoordinateSystem=PTCS_Relative
		MaxParticles=100
		SpinsPerSecondRange=(X=(Max=4.000000))
		StartSpinRange=(X=(Max=1.000000))
		StartSizeRange=(X=(Min=15.000000,Max=30.000000),Y=(Min=15.000000,Max=30.000000),Z=(Min=15.000000,Max=30.000000))
		InitialParticlesPerSecond=50000.000000
		Texture=Texture'XEffectMat.Shock.Shock_ring_a'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.625000,Max=1.625000)
		StartVelocityRange=(X=(Max=80000.000000))
	End Object
	Emitters(0)=SpriteEmitter'BWBP_SWC_Pro.TraceEmitter_SSCShockwave.SpriteEmitter1'
}
