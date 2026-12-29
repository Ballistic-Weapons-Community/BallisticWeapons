// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=dea86e3952e4
//=============================================================================
// Ammo_DarkDiamond.
//
// Ammo for DarkStar
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class Ammo_A666Diamond extends BallisticAmmo;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
defaultproperties
{
	InitialAmount=99
	IconFlashMaterial=Shader'BWBP_SkrithWar_Tex.Main.AmmoIcon_CentipedeFlash'
	PickupClass=Class'BWBP_SWC_Pro.AP_A666Diamond'
	IconMaterial=Texture'BWBP_SkrithWar_Tex.Main.AmmoIcon_Centipede'
	IconCoords=(X2=63,Y2=63)
	ItemName="Energy Crystal"
}
