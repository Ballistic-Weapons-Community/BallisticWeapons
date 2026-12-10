// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=9dd0256d77c2
//=============================================================================
// IM_RSBlackHole.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class IM_A700Rocket extends BCImpactManager;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
defaultproperties
{
	HitEffects(0)=Class'BWBP_SWC_Pro.IE_A700RocketExplodeR'
	HitDecals(0)=Class'BallisticProV55.AD_RSDarkSlow'
	HitSounds(0)=SoundGroup'BW_Core_WeaponSound.Explosions.Explode'
	HitSoundVolume=1.000000
	HitSoundRadius=1024.000000
}
