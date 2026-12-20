// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=6695e4b68bb4
//=============================================================================
// AP_M900Grenades.
//
// 3 grenades for the M900.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class AP_M920Grenades extends BallisticAmmoPickup;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
simulated event PreBeginplay()
{
}
defaultproperties
{
	AmmoAmount=3
	InventoryType=Class'BWBP_SWC_Pro.Ammo_M920Grenades'
	PickupMessage="You picked up 3 grenades for the M920"
	PickupSound=Sound'BW_Core_WeaponSound.Ammo.GrenadePickup'
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.Ammo.M900Grenades'
	DrawScale=0.500000
	CollisionRadius=8.000000
	CollisionHeight=10.000000
}
