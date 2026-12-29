// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=2e19a5f38f60
//=============================================================================
// Ammo_MD24Clip.
//
// .45 Calibre High Velocity Pistol bullets.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class Ammo_B14R7Clip extends BallisticAmmo;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
defaultproperties
{
	MaxAmmo=84
	InitialAmount=42
	IconFlashMaterial=Shader'BW_Core_WeaponTex.MD24.AmmoIcon_MD24Flash'
	PickupClass=Class'BWBP_SWC_Pro.AP_B14R7Clip'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.B14R7.AmmoIcon_B14R7'
	IconCoords=(X2=64,Y2=64)
	ItemName="10mm super B14R7 Bullets"
}
