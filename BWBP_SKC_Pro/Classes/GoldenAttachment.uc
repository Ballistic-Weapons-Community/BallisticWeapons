// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=4250ef413e46
//=============================================================================
// GoldenAttachment.
//
// 3rd person weapon attachment for the golden gun.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class GoldenAttachment extends BallisticAttachment;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SKBP10_Anims.ukx
#exec OBJ LOAD FILE=BWBP_SKBP10_Tex.utx
defaultproperties
{
	MuzzleFlashClass=Class'BallisticProV55.D49FlashEmitter'
	ImpactManager=Class'BWBP_SKC_Pro.IM_ExpBullet'
	FlashScale=0.350000
	BrassClass=Class'BallisticProV55.Brass_Pistol'
	TracerClass=Class'BallisticProV55.TraceEmitter_Pistol'
	WaterTracerClass=Class'BallisticProV55.TraceEmitter_WaterBullet'
	FlyBySound=(Sound=SoundGroup'BW_Core_WeaponSound.FlyBys.Bullet-Whizz',Volume=0.700000)
	Mesh=SkeletalMesh'BWBP_SKBP10_Anims.DesertEagle_3rd'
	RelativeLocation=(Z=6.000000)
	DrawScale=0.540000
	Skins(0)=Shader'BWBP_SKBP10_Tex.GoldEagle.GoldEagle-Shine'
	WeaponClass=Class'GoldenPistol'
}
