// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=c6d3da714f79
//=============================================================================
// AP_DarkDiamond.
//
// Pickup for DarkStar ammo.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class AP_A666Diamond extends AP_DarkDiamond;

#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
defaultproperties
{
	AmmoAmount=99
	InventoryType=Class'BWBP_SWC_Pro.Ammo_A666Diamond'
	PickupMessage="You picked up an Energy Crystal"
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.DarkStar.DarkDiamond'
	Skins(0)=Texture'BWBP_SkrithWar_Tex.Main.SSWDiamond'
}
