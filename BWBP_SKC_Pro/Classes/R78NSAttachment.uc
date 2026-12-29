// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=87134421047f
//=============================================================================
// R78Attachment.
//
// 3rd person weapon attachment for R78 Sniper Rifle
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class R78NSAttachment extends BallisticCamoAttachment;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BW_Core_WeaponAnim.ukx
#exec OBJ LOAD FILE=ONSstructureTextures.utx
defaultproperties
{
	CamoWeapon=Class'BWBP_SKC_Pro.R78NSRifle'
	MuzzleFlashClass=Class'BallisticProV55.R78FlashEmitter'
	ImpactManager=Class'BallisticProV55.IM_BigBullet'
	BrassClass=Class'BallisticProV55.Brass_Rifle'
	TracerClass=Class'BallisticProV55.TraceEmitter_Default'
	TracerChance=0.600000
	WaterTracerClass=Class'BallisticProV55.TraceEmitter_WaterBullet'
	WaterTracerMode=MU_Both
	FlyBySound=(Sound=SoundGroup'BW_Core_WeaponSound.FlyBys.Bullet-Whizz',Volume=0.700000)
	Mesh=SkeletalMesh'BW_Core_WeaponAnim.R78_TPm'
	DrawScale=0.200000
	Skins(1)=Texture'ONSstructureTextures.CoreGroup.Invisible'
	WeaponClass=Class'R78NSRifle'
}
