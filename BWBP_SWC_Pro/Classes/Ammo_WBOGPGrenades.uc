// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=aa5436f5829a
//=============================================================================
// Ammo_BOGPGrenades.
//
// Ammo for the BOGP Grenade launcher
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class Ammo_WBOGPGrenades extends BallisticAmmo;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
defaultproperties
{
	MaxAmmo=16
	InitialAmount=6
	IconFlashMaterial=Shader'BW_Core_WeaponTex.BOGP.AmmoIcon_BOGPFlash'
	PickupClass=Class'BWBP_SWC_Pro.AP_WBOGPGrenades'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.WBOGP.AmmoIcon_WBOGP'
	IconCoords=(X2=64,Y2=64)
	ItemName="WBORT-99 Neo-Rubber Slugs"
}
