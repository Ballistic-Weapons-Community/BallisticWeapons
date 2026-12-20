// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=3ef54507ef98
//=============================================================================
// Ammo_Pineapple.
//
// Ammo for the NRP57
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class Ammo_AdrenShot extends BallisticAmmo;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
defaultproperties
{
	MaxAmmo=4
	InitialAmount=1
	IconFlashMaterial=Shader'BWBP_SkrithInv_Tex.AdrenShot.AmmoIcon_AdrenShotFlash'
	PickupClass=Class'BWBP_SWC_Pro.AdrenShotPickup'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.AdrenShot.AmmoIcon_AdrenShot'
	IconCoords=(Y1=64,X2=63,Y2=127)
	ItemName="AD-420 Vial"
}
