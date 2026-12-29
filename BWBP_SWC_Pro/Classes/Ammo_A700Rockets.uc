// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=d46d152332da
//=============================================================================
// Ammo_RPG.
//
// Ammo for the G5 RPG launcher
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class Ammo_A700Rockets extends BallisticAmmo;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
defaultproperties
{
	MaxAmmo=6
	InitialAmount=2
	IconFlashMaterial=Shader'BWBP_SkrithInv_Tex.SkrithRL.AmmoIcon_SkrithRocketsFlash'
	PickupClass=Class'BWBP_SWC_Pro.AP_A700Ammo'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.SkrithRL.AmmoIcon_SkrithRockets'
	IconCoords=(X1=128,Y1=64,X2=191,Y2=127)
	ItemName="A700 Rockets"
}
