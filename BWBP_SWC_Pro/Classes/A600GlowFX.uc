// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=a5e9f9a2a1f9
//=============================================================================
// A73GlowFX.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class A600GlowFX extends BallisticEmitter;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
simulated event PostBeginPlay()
{
	Super.PostBeginPlay();
	if (WeaponAttachment(Owner) != None)
		Emitters[0].ZTest = true;
}
defaultproperties
{
	Begin Object Class=SpriteEmitter Name=SpriteEmitter1
		ZTest=False
		UniformSize=True
		ColorScale(0)=(Color=(R=255,A=150))
		ColorScale(1)=(RelativeTime=1.000000,Color=(R=255,A=150))
		ColorMultiplierRange=(X=(Max=5.000000),Y=(Min=0.500000,Max=0.500000))
		FadeOutStartTime=1.000000
		CoordinateSystem=PTCS_Relative
		MaxParticles=1
		StartLocationOffset=(X=-170.000000)
		StartSizeRange=(X=(Min=40.000000,Max=40.000000),Y=(Min=40.000000,Max=40.000000),Z=(Min=40.000000,Max=40.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.HotFlareA1'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.100000,Max=0.100000)
	End Object
	Emitters(0)=SpriteEmitter'BWBP_SWC_Pro.A600GlowFX.SpriteEmitter1'
	bNoDelete=False
}
