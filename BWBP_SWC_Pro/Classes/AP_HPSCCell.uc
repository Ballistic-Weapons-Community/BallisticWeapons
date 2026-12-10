// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=6ffe12e03e87
//=============================================================================
// AP_HVCMk9Cell
//
// Favorite ammo pickup of the HVC-Mk9 Lightning Gun
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class AP_HPSCCell extends BallisticAmmoPickup;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
defaultproperties
{
	AmmoAmount=75
	InventoryType=Class'BWBP_SWC_Pro.Ammo_HPSCCell'
	PickupMessage="You got an HPSC MK3 Energy Cell"
	PickupSound=Sound'BW_Core_WeaponSound.LightningGun.LG-AmmoPickup'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.PurpLG.PurpLGAmmoPack'
	DrawScale=0.250000
	CollisionRadius=8.000000
	CollisionHeight=4.800000
}
