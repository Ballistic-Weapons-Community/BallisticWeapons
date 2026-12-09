// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=14e859ad89b7
//=============================================================================
// IM_A73Projectile.
// 
// ImpactManager subclass for A73 projectiles
// 
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class IM_A74Projectile extends BCImpactManager;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
defaultproperties
{
	HitEffects(0)=Class'BWBP_SWC_Pro.IE_A74General'
	HitDecals(0)=Class'BWBP_SWC_Pro.AD_A74General'
	HitSounds(0)=Sound'BW_Core_WeaponSound.A73.A73Impact'
}
