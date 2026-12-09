// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=ae5ef42766b1
//=============================================================================
// Ammo_HVCCells.
//
// Ammo for the HVC-Mk9 Lightning Gun and stuff like that...
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class Ammo_HPSCCell extends BallisticAmmo;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
defaultproperties
{
	MaxAmmo=275
	InitialAmount=100
	IconFlashMaterial=Shader'BWBP_SkrithInv_Tex.PurpleLightningGun.AmmoIcon_PurpLGFlash'
	PickupClass=Class'BWBP_SWC_Pro.AP_HPSCCell'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.PurpleLightningGun.AmmoIcon_PurpLG'
	IconCoords=(X2=63,Y2=63)
	ItemName="HPSC Energy Cell"
}
