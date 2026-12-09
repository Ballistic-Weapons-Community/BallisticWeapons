// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=0de7a4ab7683
//=============================================================================
// AP_M75Clip.
//
// 2 x 7 round clip for the M75.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class AP_MagniClip extends BallisticAmmoPickup;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
defaultproperties
{
	AmmoAmount=14
	InventoryType=Class'BWBP_SWC_Pro.Ammo_Magni'
	PickupMessage="You picked up 14 rounds of ammo for the M590 Magni"
	PickupSound=Sound'BW_Core_WeaponSound.Ammo.ClipPickup'
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.Ammo.M75Clip'
	DrawScale=0.300000
	Skins(0)=Texture'BWBP_SkrithInv_Tex.MiniThor.MiniThorClipSkin'
	CollisionRadius=8.000000
	CollisionHeight=14.000000
}
