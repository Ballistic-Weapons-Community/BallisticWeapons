// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=e569cc5df7b7
//=============================================================================
// AP_BOGPGrenades.
//
// A 5 grenade BOGP pickup.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class AP_WBOGPGrenades extends BallisticAmmoPickup;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
defaultproperties
{
	AmmoAmount=5
	InventoryType=Class'BWBP_SWC_Pro.Ammo_WBOGPGrenades'
	PickupMessage="You got five WBORT-99 Neo-Rubber slugs"
	PickupSound=Sound'BW_Core_WeaponSound.Ammo.ClipPickup'
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.BOGP.BOGP_AmmoPickup'
	DrawScale=0.500000
	Skins(0)=Texture'BWBP_SkrithInv_Tex.WBOGP.whiteBOGP_Main'
	CollisionRadius=8.000000
	CollisionHeight=5.200000
}
