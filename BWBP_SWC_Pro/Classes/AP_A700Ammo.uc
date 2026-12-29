// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=7041926321e7
//=============================================================================
// AP_G5Ammo.
//
// 4 loose rockets for the G5
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class AP_A700Ammo extends BallisticAmmoPickup;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
defaultproperties
{
	AmmoAmount=2
	InventoryType=Class'BWBP_SWC_Pro.Ammo_A700Rockets'
	PickupMessage="You picked up 2 A700 Rockets"
	PickupSound=Sound'BW_Core_WeaponSound.Ammo.RocketPickup'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.SkrithRL.SkrithRocketAmmo'
	DrawScale=0.500000
	CollisionRadius=8.000000
	CollisionHeight=5.000000
}
