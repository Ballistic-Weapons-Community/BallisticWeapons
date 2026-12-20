// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=d09bcc2e792c
//=============================================================================
// Ammo_20mmRailgun.
//
// 20mm Railgun rounds.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class Ammo_Magni extends BallisticAmmo;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
defaultproperties
{
	MaxAmmo=40
	InitialAmount=20
	IconFlashMaterial=Shader'BWBP_SkrithInv_Tex.MiniThor.AmmoIcon_MiniThorFlash'
	PickupClass=Class'BWBP_SWC_Pro.AP_MagniClip'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.MiniThor.AmmoIconMiniThor'
	IconCoords=(X1=192,X2=255,Y2=63)
	ItemName="Magni Rounds"
}
