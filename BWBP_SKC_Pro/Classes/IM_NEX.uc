// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=da355df12745
//=============================================================================
// IM_NEX.
//
// ImpactManager subclass for plasma sword
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class IM_NEX extends BCImpactManager;

#exec OBJ LOAD FILE=BWBP_SKBP10_Sounds.uax
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
defaultproperties
{
	HitEffects(0)=Class'BWBP_SKC_Pro.IE_LSCarbine'
	HitEffects(1)=Class'BWBP_SKC_Pro.IE_LSCarbine'
	HitEffects(2)=Class'BWBP_SKC_Pro.IE_LSCarbine'
	HitEffects(3)=Class'BWBP_SKC_Pro.IE_LSCarbine'
	HitEffects(4)=Class'BWBP_SKC_Pro.IE_LSCarbine'
	HitEffects(5)=Class'BWBP_SKC_Pro.IE_LSCarbine'
	HitEffects(6)=Class'BWBP_SKC_Pro.IE_LSCarbine'
	HitEffects(7)=Class'BWBP_SKC_Pro.IE_LSCarbine'
	HitEffects(8)=Class'BWBP_SKC_Pro.IE_LSCarbine'
	HitEffects(9)=Class'BallisticProV55.IE_BulletWater'
	HitEffects(10)=Class'BWBP_SKC_Pro.IE_LSCarbine'
	HitDecals(0)=Class'BallisticProV55.AD_Knife'
	HitDecals(1)=Class'BallisticProV55.AD_Knife'
	HitDecals(2)=Class'BallisticProV55.AD_Knife'
	HitDecals(3)=Class'BallisticProV55.AD_Knife'
	HitDecals(4)=Class'BallisticProV55.AD_KnifeWood'
	HitDecals(5)=Class'BallisticProV55.AD_KnifeWood'
	HitDecals(6)=Class'BallisticProV55.AD_Knife'
	HitDecals(7)=Class'BallisticProV55.AD_Knife'
	HitDecals(8)=Class'BallisticProV55.AD_Knife'
	HitDecals(10)=Class'BallisticProV55.AD_Knife'
	HitSounds(0)=Sound'BWBP_SKBP10_Sounds.NEX.NEX-HitWall'
	HitSounds(1)=Sound'BWBP_SKBP10_Sounds.NEX.NEX-HitWall'
	HitSounds(2)=Sound'BWBP_SKBP10_Sounds.NEX.NEX-HitWall'
	HitSounds(3)=SoundGroup'BWBP_SKBP10_Sounds.NEX.NEX-HitMetal'
	HitSounds(4)=SoundGroup'BW_Core_WeaponSound.A73.A73WoodHit'
	HitSounds(5)=SoundGroup'BW_Core_WeaponSound.A73.A73WoodHit'
	HitSounds(6)=Sound'BWBP_SKBP10_Sounds.NEX.NEX-HitWall'
	HitSounds(7)=Sound'BWBP_SKBP10_Sounds.NEX.NEX-HitWall'
	HitSounds(8)=Sound'BWBP_SKBP10_Sounds.NEX.NEX-HitWall'
	HitSounds(9)=SoundGroup'BW_Core_WeaponSound.NRP57.NRP57-Water'
	HitSounds(10)=Sound'BWBP_SKBP10_Sounds.NEX.NEX-HitWall'
	HitSoundVolume=0.700000
	HitDelay=0.250000
}
