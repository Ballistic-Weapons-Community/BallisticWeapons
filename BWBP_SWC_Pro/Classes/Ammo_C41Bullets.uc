// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=cabc30405ea7
//=============================================================================
// Ammo_556mm.
//
// 5.56mm bullet ammo. Used by several of the ballistic weapons.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class Ammo_C41Bullets extends BallisticAmmo;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
defaultproperties
{
	InitialAmount=100
	IconFlashMaterial=Shader'BWBP_SkrithInv_Tex.C41.AmmoIcon_C41Flash'
	PickupClass=Class'BWBP_SWC_Pro.AP_C41Bullets'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.C41.AmmoIcon_C41'
	IconCoords=(X1=128,X2=191,Y2=63)
	ItemName="C41 Bullets"
}
