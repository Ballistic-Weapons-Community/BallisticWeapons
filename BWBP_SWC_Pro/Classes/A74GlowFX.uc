// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=0665303a234f
//=============================================================================
// A73GlowFX.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class A74GlowFX extends BallisticEmitter;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
simulated event PostBeginPlay()
{
	Super.PostBeginPlay();
	if (WeaponAttachment(Owner) != None)
		Emitters[0].ZTest = true;
}
defaultproperties
{
	Begin Object Class=SpriteEmitter Name=SpriteEmitter2
		UseColorScale=True
		ZTest=False
		UniformSize=True
		ColorScale(0)=(Color=(B=43,G=142,R=196,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=44,G=140,R=190,A=255))
		FadeOutStartTime=1.000000
		CoordinateSystem=PTCS_Relative
		MaxParticles=1
		StartLocationOffset=(X=-170.000000)
		StartSizeRange=(X=(Min=60.000000,Max=60.000000),Y=(Min=60.000000,Max=60.000000),Z=(Min=60.000000,Max=60.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.HotFlareA1'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.100000,Max=0.100000)
	End Object
	Emitters(0)=SpriteEmitter'BWBP_SWC_Pro.A74GlowFX.SpriteEmitter2'
	bNoDelete=False
}
