// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=ef544c245896
//=============================================================================
// Ammo_NEXCells.
//
// Ammo for the Nexron Plas Edge
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class Ammo_NEXCells extends BallisticAmmo;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SKBP10_Tex.utx
defaultproperties
{
	MaxAmmo=100
	InitialAmount=100
	IconFlashMaterial=Shader'BW_Core_WeaponTex.Icons.AmmoIcon_LGFlash'
	PickupClass=Class'BallisticProV55.AP_A73Clip'
	IconMaterial=Texture'BWBP_SKBP10_Tex.XavPlasCannon.AmmoIconXav'
	IconCoords=(X2=63,Y2=63)
	ItemName="NEX Plas-Edge Cell Ammo"
}
