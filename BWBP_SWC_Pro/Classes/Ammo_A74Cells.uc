// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=fc83802fe2f1
//=============================================================================
// Ammo_Cells.
//
// Ammo for the A73 Skrith Rifle
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class Ammo_A74Cells extends BallisticAmmo;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
defaultproperties
{
	MaxAmmo=120
	InitialAmount=50
	IconFlashMaterial=Shader'BW_Core_WeaponTex.Icons.AmmoIconsFlashing'
	PickupClass=Class'BWBP_SWC_Pro.AP_A74Clip'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.SkrithHR.AmmoIcon_SkrithHR'
	IconCoords=(X1=256,Y1=64,X2=319,Y2=127)
	ItemName="Skrith A74 Cell Ammo"
}
